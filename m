From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-toolbelt: 1.9.4 -> 1.10.0
Date: Thu, 12 Feb 2026 14:14:03 +0000
Message-ID: <489802.patch.8f5be973bd64@nixpkgs.nixlore.dev>
In-Reply-To: <489802@nixpkgs.nixlore.dev>
References: <489802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489802/commits/8f5be973bd640e55e413a7b6fab02211cdf6a08c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-toolbelt/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gi/git-toolbelt/package.nix b/pkgs/by-name/gi/git-toolbelt/package.nix
index fd1c135aa9c7..1fc88f93f85d 100644
--- a/pkgs/by-name/gi/git-toolbelt/package.nix
+++ b/pkgs/by-name/gi/git-toolbelt/package.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "git-toolbelt";
-  version = "1.9.4";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "nvie";
     repo = "git-toolbelt";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-6ubxMGDi5ocSh8q8rDujxpViT1OmVi7JzH+R6V/88UQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2jpgwB2DEoRtV+WGe81X1rnC7T4+FmJovOFx+4lifQw=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -31,8 +31,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     install -Dm755 git-* -t "$out"/bin
 
     for exe in "$out"/bin/*; do
-        wrapProgram "$exe" \
-            --prefix PATH : "$out"/bin:${lib.makeBinPath finalAttrs.buildInputs}
+      wrapProgram "$exe" \
+        --prefix PATH : "$out"/bin:${lib.makeBinPath finalAttrs.buildInputs}
     done
 
     runHook postInstall
