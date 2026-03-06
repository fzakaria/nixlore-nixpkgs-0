From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pwdsphinx: 2.0.3 -> 2.0.4
Date: Fri, 06 Mar 2026 19:02:54 +0000
Message-ID: <497312.patch.6207ccfbee73@nixpkgs.nixlore.dev>
In-Reply-To: <497312@nixpkgs.nixlore.dev>
References: <497312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497312/commits/6207ccfbee730f5ab54193dde657fb5b5ffc85f8
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pw/pwdsphinx/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pw/pwdsphinx/package.nix b/pkgs/by-name/pw/pwdsphinx/package.nix
index 72ea1d7397d9..d3d9bc1dfac3 100644
--- a/pkgs/by-name/pw/pwdsphinx/package.nix
+++ b/pkgs/by-name/pw/pwdsphinx/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pwdsphinx";
-  version = "2.0.3";
+  version = "2.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stef";
     repo = "pwdsphinx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-COSfA5QqIGWEnahmo5klFECK7XjyabGs1nG9vyhj/DM=";
+    hash = "sha256-wAvcXSAoaottnsnvlD2QnLP3QIithI6xplo5tN8yjVg=";
   };
 
   postPatch = ''
@@ -55,7 +55,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   preCheck = ''
     mkdir -p ~/.config/sphinx
-    cp ${finalAttrs.src}/configs/config ~/.config/sphinx/config
+    cp ${finalAttrs.src}/sphinx.cfg_sample ~/.config/sphinx/config
+    substituteInPlace ~/.config/sphinx/config \
+      --replace-fail 'pinentry=/usr/bin/pinentry' 'pinentry="/usr/bin/pinentry"' \
+      --replace-fail 'log=' 'log=""'
     # command fails without key but the command generates the key, so always pass
     $out/bin/sphinx init || true
   '';
