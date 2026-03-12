From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] ugdb: remove with lib
Date: Thu, 12 Mar 2026 13:20:31 +0000
Message-ID: <499258.patch.6bfa95ba8853@nixpkgs.nixlore.dev>
In-Reply-To: <499258@nixpkgs.nixlore.dev>
References: <499258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499258/commits/6bfa95ba88539cf7836a00becae5f555d422f63d
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ug/ugdb/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ug/ugdb/package.nix b/pkgs/by-name/ug/ugdb/package.nix
index dfaf43225f4f..95212eddecbe 100644
--- a/pkgs/by-name/ug/ugdb/package.nix
+++ b/pkgs/by-name/ug/ugdb/package.nix
@@ -28,13 +28,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Upstream has a failing test :<
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     description = "Alternative TUI for gdb";
     homepage = "https://github.com/ftilde/ugdb";
     changelog = "https://github.com/ftilde/ugdb/blob/master/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = [ maintainers.justdeeevin ];
+    license = lib.licenses.mit;
+    maintainers = with lib; [ maintainers.justdeeevin ];
     mainProgram = "ugdb";
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix;
   };
 })
