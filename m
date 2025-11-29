From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zeekscript: set updateScript to use VERSION file
Date: Sat, 29 Nov 2025 16:09:25 +0000
Message-ID: <466301.patch.52bb7d8759ef@nixpkgs.nixlore.dev>
In-Reply-To: <466301@nixpkgs.nixlore.dev>
References: <466301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466301/commits/52bb7d8759effb6b73856b4dc4427119d03eedec
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zeekscript/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ze/zeekscript/package.nix b/pkgs/by-name/ze/zeekscript/package.nix
index 26bc495ece64..ae784bd464ac 100644
--- a/pkgs/by-name/ze/zeekscript/package.nix
+++ b/pkgs/by-name/ze/zeekscript/package.nix
@@ -2,7 +2,7 @@
   lib,
   python3,
   fetchFromGitHub,
-  unstableGitUpdater,
+  writeScript,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -36,7 +36,18 @@ python3.pkgs.buildPythonApplication rec {
     "zeekscript"
   ];
 
-  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
+  passthru.updateScript = writeScript "update-${pname}" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p git common-updater-scripts
+    tmpdir="$(mktemp -d)"
+    git clone "${src.gitRepoUrl}" "$tmpdir"
+    pushd "$tmpdir"
+    newVersion=$(cat VERSION)
+    newRevision=$(git log -s -n 1 --pretty='format:%H' VERSION)
+    popd
+    rm -rf "$tmpdir"
+    update-source-version "${pname}" "$newVersion" --rev="$newRevision"
+  '';
 
   meta = {
     description = "Zeek script formatter and analyzer";
