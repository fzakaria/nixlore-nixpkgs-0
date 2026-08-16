From: "Oleksandr Usov" <a.s.usov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: fix interpreter paths in contrib scripts
Date: Sun, 16 Aug 2026 03:19:22 +0000
Message-ID: <553194.patch.b3c30e640a49@nixpkgs.nixlore.dev>
In-Reply-To: <553194@nixpkgs.nixlore.dev>
References: <553194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553194/commits/b3c30e640a49e95be1b1392e6fe209f6d3a93519
X-GitHub-Login: usovalx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index a6fe8a13efc3..ddb54bc06501 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -347,6 +347,16 @@ stdenv.mkDerivation (finalAttrs: {
     cp -a contrib $out/share/git/
     mkdir -p $out/share/bash-completion/completions
     ln -s $out/share/git/contrib/completion/git-prompt.sh $out/share/bash-completion/completions/
+  ''
+
+  + lib.optionalString perlSupport ''
+
+    substituteInPlace $out/share/git/contrib/git-jump/git-jump \
+      --replace-fail "perl -ne '" "${lib.getExe perlPackages.perl} -ne '" \
+      --replace-fail "perl -pe '" "${lib.getExe perlPackages.perl} -pe '"
+  ''
+
+  + ''
 
     # grep is a runtime dependency, need to patch so that it's found
     substituteInPlace $out/libexec/git-core/git-sh-setup \
@@ -406,6 +416,11 @@ stdenv.mkDerivation (finalAttrs: {
     done
   ''
 
+  + lib.optionalString pythonSupport ''
+    substituteInPlace $out/share/git/contrib/fast-import/import-zips.py \
+      --replace-fail "#!/usr/bin/env python" "#!${lib.getExe python3}"
+  ''
+
   + (
     if svnSupport then
       ''
