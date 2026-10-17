From: "Simonas Kazlauskas" <git@kazlauskas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/frigate: drop the write^execute restriction
Date: Sat, 17 Oct 2026 11:50:23 +0000
Message-ID: <575222.patch.d164db8ef3da@nixpkgs.nixlore.dev>
In-Reply-To: <575222@nixpkgs.nixlore.dev>
References: <575222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575222/commits/d164db8ef3daf5a973dbacc70c8617044f020fe2
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using OpenVINO as the model executor, this limitation prevents the
model from being loaded at all with an exception as follows:

```
Process frigate.detector:ov:
Traceback (most recent call last):
  File "/nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/python3.13/multiprocessing/process.py", line 313, in _bootstrap
    self.run()
    ~~~~~~~~^^
  File "/nix/store/z17l2l4r35vvi9012inb4acp96641wf7-frigate-0.18.1/lib/python3.13/site-packages/frigate/object_detection/base.py", line 143, in run
    object_detector = LocalObjectDetector(detector_config=self.detector_config)
  File "/nix/store/z17l2l4r35vvi9012inb4acp96641wf7-frigate-0.18.1/lib/python3.13/site-packages/frigate/object_detection/base.py", line 62, in __init__
    self.detect_api = create_detector(detector_config)
                      ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/z17l2l4r35vvi9012inb4acp96641wf7-frigate-0.18.1/lib/python3.13/site-packages/frigate/detectors/__init__.py", line 18, in create_detector
    return api(detector_config)
  File "/nix/store/z17l2l4r35vvi9012inb4acp96641wf7-frigate-0.18.1/lib/python3.13/site-packages/frigate/detectors/plugins/openvino.py", line 61, in __init__
    self.runner = OpenVINOModelRunner(
                  ~~~~~~~~~~~~~~~~~~~^
        model_path=detector_config.model.path,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        device=detector_config.device,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        model_type=detector_config.model.model_type,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/z17l2l4r35vvi9012inb4acp96641wf7-frigate-0.18.1/lib/python3.13/site-packages/frigate/detectors/detection_runners.py", line 342, in __init__
    self.compiled_model = self.ov_core.compile_model(
                          ~~~~~~~~~~~~~~~~~~~~~~~~~~^
        model=model_path, device_name=device
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/a8kgdp47lzw1g34cm3vz8551917w76zy-python3.13-openvino-2026.4.0/lib/python3.13/site-packages/openvino/_ov_api.py", line 646, in compile_model
    super().compile_model(model, device_name, {} if config is None else config),
    ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
RuntimeError: Exception from src/inference/src/cpp/core.cpp:132:
Exception from src/inference/src/dev/plugin.cpp:59:
can't protect
```

Frigate continues running (because its supervisor process upon noticing
a detector crash fails to kill the frigate process,) but detections will
not work.

Co-Authored-By: Martin Weinelt <hexa@darmstadt.ccc.de>
---
 nixos/modules/services/video/frigate.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 7ca838b46d92..ecea71abbc36 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -148,6 +148,7 @@ let
   withCoralUSB = any (d: d.type == "edgetpu" && hasPrefix "usb" d.device or "") detectors;
   withCoralPCI = any (d: d.type == "edgetpu" && hasPrefix "pci" d.device or "") detectors;
   withCoral = withCoralPCI || withCoralUSB;
+  withOpenVINO = any (d: d.type == "openvino") detectors;
 in
 
 {
@@ -818,8 +819,9 @@ in
         ProtectKernelTunables = true;
         ProtectSystem = "strict";
 
-        # No JIT compilation
-        MemoryDenyWriteExecute = true;
+        # OpenVINO calls `mprotect(PROT_READ|PROT_WRITE|PROT_EXEC)` as confirmed by strace. See
+        # #575222.
+        MemoryDenyWriteExecute = !withOpenVINO;
 
         # No ABI personality changes
         LockPersonality = true;
