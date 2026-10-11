From: "lights" <lightsabit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/nvidia-container-toolkit: document the runtime mode requirement
Date: Sun, 11 Oct 2026 17:10:38 +0000
Message-ID: <572891.patch.7768c0265c85@nixpkgs.nixlore.dev>
In-Reply-To: <572891@nixpkgs.nixlore.dev>
References: <572891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572891/commits/7768c0265c8578c587d82298ae87a667b1826ac2
X-GitHub-Login: lightsabit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In its default auto mode, nvidia-container-runtime generates its own
CDI spec for GPUs requested through NVIDIA_VISIBLE_DEVICES. On NixOS
that fails, since there is no ld.so.cache and the driver libraries are
outside the paths the runtime searches:

  failed to locate versioned driver libraries

Requests by CDI device name are not affected, because auto mode then
switches to cdi and uses the spec this module generates. The module
only writes /etc/nvidia-container-runtime/config.toml for the
deprecated virtualisation.docker.enableNvidia, so document the
mode = "cdi" setting on the enable option.

Signed-off-by: lights <lightsabit@gmail.com>
---
 .../hardware/nvidia-container-toolkit/default.nix    | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
index c6c744ca8311..ada1f6cb8aca 100644
--- a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
+++ b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
@@ -46,6 +46,18 @@
           description = ''
             Enable dynamic CDI configuration for Nvidia devices by running
             nvidia-container-toolkit on boot.
+
+            Containers that run through `nvidia-container-runtime` and request
+            GPUs with {env}`NVIDIA_VISIBLE_DEVICES`, as NVIDIA's Kubernetes
+            device plugin does, fail to start in the runtime's default `auto`
+            mode: the runtime generates its own specification for such requests
+            and cannot locate the driver libraries on NixOS. Set `mode = "cdi"`
+            in the `[nvidia-container-runtime]` section of
+            {file}`/etc/nvidia-container-runtime/config.toml` so that it uses
+            the specification generated here instead. Requests by CDI device
+            name, such as `nvidia.com/gpu=all`, already use it in `auto` mode.
+            This module only writes that file when the deprecated
+            {option}`virtualisation.docker.enableNvidia` is set.
           '';
         };
 
