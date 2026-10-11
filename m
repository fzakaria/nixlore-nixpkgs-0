From: "lights" <lightsabit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/nvidia-container-toolkit: document device name matching
Date: Sun, 11 Oct 2026 17:10:39 +0000
Message-ID: <572891.patch.7cad12f5f169@nixpkgs.nixlore.dev>
In-Reply-To: <572891@nixpkgs.nixlore.dev>
References: <572891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572891/commits/7cad12f5f1697711ca7052b93e77e21529fcdd85
X-GitHub-Login: lightsabit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In cdi mode, nvidia-container-runtime turns each ID in
NVIDIA_VISIBLE_DEVICES into nvidia.com/gpu=<ID>. The module passes a
single --device-name-strategy, index by default, while NVIDIA's
Kubernetes device plugin passes GPU UUIDs by default. A GPU allocated
by the plugin then doesn't resolve against the generated spec until
one of the two sides changes. Note this on device-name-strategy.

Signed-off-by: lights <lightsabit@gmail.com>
---
 .../services/hardware/nvidia-container-toolkit/default.nix  | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
index ada1f6cb8aca..201eb0c34515 100644
--- a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
+++ b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
@@ -73,6 +73,12 @@
             passed to `nvidia-ctk cdi generate`. This will affect how
             you reference the device using `nvidia.com/gpu=` in
             the container runtime.
+
+            In `cdi` mode, `nvidia-container-runtime` looks up each ID in
+            {env}`NVIDIA_VISIBLE_DEVICES` as `nvidia.com/gpu=<ID>`. NVIDIA's
+            Kubernetes device plugin passes GPU UUIDs by default, so either
+            use `"uuid"` here or run the plugin with `DEVICE_ID_STRATEGY=index`.
+            `NVIDIA_VISIBLE_DEVICES=all` works with any strategy.
           '';
         };
 
