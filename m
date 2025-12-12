From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zeekscript: set updateScript to use VERSION file
Date: Fri, 12 Dec 2025 23:13:23 +0000
Message-ID: <470282.patch.5d5af4e65ad1@nixpkgs.nixlore.dev>
In-Reply-To: <470282@nixpkgs.nixlore.dev>
References: <470282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470282/commits/5d5af4e65ad13f9d5879674c1bb463fd6d3721a6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 52bb7d8759effb6b73856b4dc4427119d03eedec)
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
