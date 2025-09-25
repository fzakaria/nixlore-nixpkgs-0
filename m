From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] git-recent: remove `with lib;` from `meta`
Date: Thu, 25 Sep 2025 19:41:18 +0000
Message-ID: <446131.patch.f31e7282f880@nixpkgs.nixlore.dev>
In-Reply-To: <446131@nixpkgs.nixlore.dev>
References: <446131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446131/commits/f31e7282f880140d7db5a2f613b6739f5f7bdae9
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-recent/default.nix             | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/version-management/git-recent/default.nix b/pkgs/applications/version-management/git-recent/default.nix
index ca8e18ebd5d8..8c62e83a33b7 100644
--- a/pkgs/applications/version-management/git-recent/default.nix
+++ b/pkgs/applications/version-management/git-recent/default.nix
@@ -37,12 +37,12 @@ stdenv.mkDerivation (finalAttrs: {
       }"
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/paulirish/git-recent";
     description = "See your latest local git branches, formatted real fancy";
-    license = licenses.mit;
-    platforms = platforms.all;
-    maintainers = [ maintainers.jlesquembre ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.jlesquembre ];
     mainProgram = "git-recent";
   };
 })
