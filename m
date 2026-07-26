From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-swap: define cache directories
Date: Sun, 26 Jul 2026 11:45:27 +0000
Message-ID: <545924.patch.ae065a2d8353@nixpkgs.nixlore.dev>
In-Reply-To: <545924@nixpkgs.nixlore.dev>
References: <545924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545924/commits/ae065a2d83537d2039259547bc4dadd3d0d26db1
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/llama-swap.nix        | 20 ++++---------------
 1 file changed, 4 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/networking/llama-swap.nix b/nixos/modules/services/networking/llama-swap.nix
index b1ca322756db..b68c1b650c93 100644
--- a/nixos/modules/services/networking/llama-swap.nix
+++ b/nixos/modules/services/networking/llama-swap.nix
@@ -42,15 +42,6 @@ in
       '';
     };
 
-    useLlamaCppCacheDir = lib.mkOption {
-      type = lib.types.bool;
-      default = false;
-      description = ''
-        Whether to use {file}`/var/cache/llama-cpp` as {env}`LLAMA_CACHE` instead
-        of {file}`/var/cache/llama-swap` to share models and other cache with {option}`services.llama-cpp`.
-      '';
-    };
-
     tls = {
       enable = lib.mkEnableOption "TLS encryption";
 
@@ -122,8 +113,9 @@ in
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
 
-      environment = {
-        LLAMA_CACHE = lib.mkDefault "/var/cache/${config.systemd.services.llama-swap.serviceConfig.CacheDirectory}";
+      environment = rec {
+        XDG_CACHE_HOME = "/var/cache/${config.systemd.services.llama-swap.serviceConfig.CacheDirectory}";
+        LLAMA_CACHE = "${XDG_CACHE_HOME}/huggingface/hub";
       };
 
       serviceConfig = {
@@ -143,11 +135,7 @@ in
         Restart = "on-failure";
         RestartSec = 3;
 
-        CacheDirectory =
-          if cfg.useLlamaCppCacheDir then
-            config.systemd.services.llama-cpp.serviceConfig.CacheDirectory
-          else
-            "llama-swap";
+        CacheDirectory = "llama-swap";
 
         # for GPU acceleration
         PrivateDevices = false;
