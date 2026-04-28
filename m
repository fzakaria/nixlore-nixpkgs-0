From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] plover.dev: add additional meta information
Date: Tue, 28 Apr 2026 16:37:18 +0000
Message-ID: <514463.patch.3acc21a47388@nixpkgs.nixlore.dev>
In-Reply-To: <514463@nixpkgs.nixlore.dev>
References: <514463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514463/commits/3acc21a47388fa5d568236dc3cbcce578d7eff9e
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e27c0ae0d5128e835caa212da367ea9f427cce19)
---
 pkgs/applications/misc/plover/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
index 7216535f3749..dcdf08f8814b 100644
--- a/pkgs/applications/misc/plover/default.nix
+++ b/pkgs/applications/misc/plover/default.nix
@@ -66,14 +66,17 @@
 
       pythonImportsCheck = [ "plover" ];
 
-      meta = with lib; {
-        broken = stdenv.hostPlatform.isDarwin;
+      meta = {
         description = "OpenSteno Plover stenography software";
+        homepage = "https://www.openstenoproject.org/plover/";
+        mainProgram = "plover";
         maintainers = with lib.maintainers; [
           twey
           kovirobi
         ];
         license = lib.licenses.gpl2Plus;
+        platforms = lib.platforms.unix;
+        broken = stdenv.hostPlatform.isDarwin;
       };
     }
   );
