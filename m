From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zeekscript: switch rev to tag
Date: Mon, 27 Apr 2026 22:28:42 +0000
Message-ID: <514232.patch.efa081c52117@nixpkgs.nixlore.dev>
In-Reply-To: <514232@nixpkgs.nixlore.dev>
References: <514232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514232/commits/efa081c5211733b56a2c795b7d875a11a113ddb1
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a bonus, this also allows removal of the custom update script.
---
 pkgs/by-name/ze/zeekscript/package.nix | 16 +---------------
 1 file changed, 1 insertion(+), 15 deletions(-)

diff --git a/pkgs/by-name/ze/zeekscript/package.nix b/pkgs/by-name/ze/zeekscript/package.nix
index 661cda3bcba6..82719a04292f 100644
--- a/pkgs/by-name/ze/zeekscript/package.nix
+++ b/pkgs/by-name/ze/zeekscript/package.nix
@@ -2,7 +2,6 @@
   lib,
   python3,
   fetchFromGitHub,
-  writeScript,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -13,7 +12,7 @@ python3.pkgs.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "zeek";
     repo = "zeekscript";
-    rev = "065edacf0321dd9a0cdd64285b93dec954bf448e";
+    tag = "v${version}";
     hash = "sha256-uNVmY+yJy/4H/zRGqg68Pop2TcwZgsrT46cdx3bhKIo=";
   };
 
@@ -36,19 +35,6 @@ python3.pkgs.buildPythonApplication rec {
     "zeekscript"
   ];
 
-  passthru.updateScript = writeScript "update-${pname}" ''
-    #!/usr/bin/env nix-shell
-    #!nix-shell -i bash -p git common-updater-scripts
-    tmpdir="$(mktemp -d)"
-    git clone "${src.gitRepoUrl}" "$tmpdir"
-    pushd "$tmpdir"
-    newVersion=$(cat VERSION)
-    newRevision=$(git log -s -n 1 --pretty='format:%H' VERSION)
-    popd
-    rm -rf "$tmpdir"
-    update-source-version "${pname}" "$newVersion" --rev="$newRevision"
-  '';
-
   meta = {
     description = "Zeek script formatter and analyzer";
     homepage = "https://github.com/zeek/zeekscript";
