From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/frigate: check config before starting service
Date: Fri, 01 Aug 2025 00:14:15 +0000
Message-ID: <429985.c3141705080@nixpkgs.nixlore.dev>
In-Reply-To: <429985@nixpkgs.nixlore.dev>
References: <429985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429985#issuecomment-3141705080
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```patch
commit f58bf659f7db10c0ac257ccd6113ec14497cdb87 (HEAD -> frigate-validate-config)
Author: Martin Weinelt <hexa@darmstadt.ccc.de>
Date:   Fri Aug 1 02:10:28 2025 +0200

    nixos/frigate: validate config at build time

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 52e7501bbd51..199ed7f59ece 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -30,6 +30,15 @@ let
 
   filteredConfig = converge (filterAttrsRecursive (_: v: !elem v [ null ])) cfg.settings;
 
+  configFile = pkgs.runCommand "frigate.yml" {
+    preferLocalBuilds = true;
+  } ''
+    cp ${format.generate "frigate.yml" filteredConfig} $out
+    export CONFIG_FILE=$out
+    export PYTHONPATH=${cfg.package.pythonPath}
+    ${cfg.package.python.interpreter} -m frigate --validate-config
+  '';
+
   cameraFormat =
     with types;
     submodule {
@@ -636,7 +645,7 @@ in
             rm --recursive --force /var/cache/frigate/!(model_cache)
           '')
           (pkgs.writeShellScript "frigate-create-writable-config" ''
-            cp --no-preserve=mode "${format.generate "frigate.yml" filteredConfig}" /run/frigate/frigate.yml
+            cp --no-preserve=mode ${configFile} /run/frigate/frigate.yml
           '')
         ];
         ExecStart = "${cfg.package.python.interpreter} -m frigate";
```
```
frigate.yml> building '/nix/store/nbdp6wz2cmg29hm2bky3lh34p0jpjy91-frigate.yml.drv' on 'ssh://hexa@build1.darmstadt.ccc.de'
frigate.yml> copying path '/nix/store/93zyks5fzrv97zcjybn3l52ybvvpz3yk-rocmcxx' from 'https://cache.nixos.org'...
copying 0 paths
frigate.yml> 2025-08-01 00:13:21.535260: I tensorflow/core/platform/cpu_feature_guard.cc:210] This TensorFlow binary is optimized to use available CPU instructions in performance-critical operations.
frigate.yml> To enable the following instructions: AVX2 AVX512F FMA, in other operations, rebuild TensorFlow with the appropriate compiler flags.
frigate.yml> Traceback (most recent call last):
frigate.yml>   File "/nix/store/jxkf1qgkqbhzbkxhpd8ibmcgm5mr4j27-frigate-0.15.2/lib/python3.12/site-packages/frigate/detectors/plugins/cpu_tfl.py", line 11, in <module>
frigate.yml>     from tflite_runtime.interpreter import Interpreter
frigate.yml> ModuleNotFoundError: No module named 'tflite_runtime'
frigate.yml> 
frigate.yml> During handling of the above exception, another exception occurred:
frigate.yml> 
frigate.yml> AttributeError: 'MessageFactory' object has no attribute 'GetPrototype'
frigate.yml> [2025-08-01 00:13:32] frigate.util.config            INFO    : Checking if frigate config needs migration...
frigate.yml> /nix/store/i75fviw8aqz82b2yabqpq9hr390gzdzy-python3.12-pydantic-2.11.7/lib/python3.12/site-packages/pydantic/main.py:705: UserWarning: A custom validator is returning a value other than `self`.
frigate.yml> Returning anything other than `self` from a top level model validator isn't supported when validating via `__init__`.
frigate.yml> See the `model_validator` docs (https://docs.pydantic.dev/latest/concepts/validators/#model-validators) for more details.
frigate.yml>   return cls.__pydantic_validator__.validate_python(
frigate.yml> [2025-08-01 00:13:32] frigate.util.config            ERROR   : Config file is read-only, unable to migrate config file.
frigate.yml> [2025-08-01 00:13:32] frigate.util.services          WARNING : Did not detect hwaccel, using a GPU for accelerated video decoding is highly recommended
frigate.yml> [tcp @ 0x6eba4c0] Connection to tcp://127.0.0.1:8080 failed: Connection refused
frigate.yml> [ WARN:0@11.937] global cap_gstreamer.cpp:1173 isPipelinePlaying OpenCV | GStreamer warning: GStreamer: pipeline have not been created
frigate.yml> [ WARN:0@11.937] global cap.cpp:175 open VIDEOIO(GSTREAMER): raised OpenCV exception:
frigate.yml> 
frigate.yml> OpenCV(4.11.0) /build/source/modules/videoio/src/cap_gstreamer.cpp:1468: error: (-215:Assertion failed) uridecodebin in function 'open'
frigate.yml> 
frigate.yml> 
frigate.yml> *************************************************************
frigate.yml> *** Your config file is valid.                            ***
frigate.yml> *************************************************************
```
Wondering if we eventually need to provide an opt-out for this, since frigate might probe for hardware devices that are not available in the build sandbox.
