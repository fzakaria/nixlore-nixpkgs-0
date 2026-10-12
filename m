From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tabbyapi: rocm support
Date: Mon, 12 Oct 2026 10:13:23 +0000
Message-ID: <573140.patch.96e36829b28f@nixpkgs.nixlore.dev>
In-Reply-To: <573140@nixpkgs.nixlore.dev>
References: <573140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573140/commits/96e36829b28f7ea38f1d65a7d867cc47fa467276
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/tabbyapi.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/tabbyapi.nix b/nixos/modules/services/web-apps/tabbyapi.nix
index ac8397205bfe..bb2ac5bef844 100644
--- a/nixos/modules/services/web-apps/tabbyapi.nix
+++ b/nixos/modules/services/web-apps/tabbyapi.nix
@@ -915,11 +915,12 @@ in
   config = lib.mkIf cfg.enable {
     assertions = [
       {
-        assertion = cfg.package.passthru.cudaSupport;
+        assertion = cfg.package.passthru.cudaSupport || cfg.package.passthru.rocmSupport;
         message = ''
-          TabbyAPI requires CUDA support to function. The configured package does not have CUDA enabled.
+          TabbyAPI requires CUDA or ROCm support to function.
           Consider setting:
             services.tabbyapi.package = pkgs.pkgsCuda.tabbyapi;
+            services.tabbyapi.package = pkgs.pkgsRocm.tabbyapi;
         '';
       }
       {
