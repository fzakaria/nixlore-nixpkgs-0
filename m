From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtualisation.containers: use stable symlink for catatonit init_path
Date: Fri, 26 Jun 2026 07:36:33 +0000
Message-ID: <535528.patch.78ed8204fee7@nixpkgs.nixlore.dev>
In-Reply-To: <535528@nixpkgs.nixlore.dev>
References: <535528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535528/commits/78ed8204fee797445627553e906f2c6f99b1836c
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using a direct Nix store path for `init_path` in containers.conf means
preexisting containers break after a garbage collection removes the old
catatonit version, even when a newer one is available.

Switch to `/run/current-system/sw/libexec/podman/catatonit` so the path remains valid across updates
and GC runs.

Fixes #350186

Signed-off-by: Jairo Llopis <jairo@moduon.team>
Assisted-by: goose (MiniMax-M3.1-Flash)
---
 nixos/modules/virtualisation/containers.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index 41d609b6380b..ae93e257f3b8 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -175,8 +175,11 @@ in
 
       virtualisation.containers = {
         containersConf.settings = {
-          engine = lib.mkIf cfg.ociSeccompBpfHook.enable {
-            hooks_dir = [ config.boot.kernelPackages.oci-seccomp-bpf-hook ];
+          engine = {
+            init_path = lib.mkDefault "/run/current-system/sw/libexec/podman/catatonit";
+            hooks_dir = lib.optionalAttrs cfg.ociSeccompBpfHook.enable [
+              config.boot.kernelPackages.oci-seccomp-bpf-hook
+            ];
           };
           containers = {
             default_sysctls = lib.mkDefault [ "net.ipv4.ping_group_range=0 0" ];
