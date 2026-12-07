From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] justbuild: find python3 and pandoc through nativeBuildInputs
Date: Mon, 07 Dec 2026 13:48:56 +0000
Message-ID: <598771.patch.05be1e958ede@nixpkgs.nixlore.dev>
In-Reply-To: <598771@nixpkgs.nixlore.dev>
References: <598771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598771/commits/05be1e958ede728ae9bd814240467ff736f016ba
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

${python3} and ${pandoc} resolve to the packages built for the host
platform, but both tools run at build time. nativeBuildInputs provides
the ones built for the build platform on PATH.

bootstrap.py runs just-mr.py and parallel-bootstrap-traverser.py. Their
shebangs use /usr/bin/env, which doesn't work in the build sandbox.
Replace them with patchShebangs, which takes python3 from PATH.
---
 pkgs/by-name/ju/justbuild/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ju/justbuild/package.nix b/pkgs/by-name/ju/justbuild/package.nix
index 48ef27cbadba..a8b32e3521ee 100644
--- a/pkgs/by-name/ju/justbuild/package.nix
+++ b/pkgs/by-name/ju/justbuild/package.nix
@@ -62,6 +62,9 @@ stdenv.mkDerivation rec {
     wget
     coreutils
 
+    # Converts the man pages
+    pandoc
+
     # Dependencies of just
     cli11
     fmt
@@ -82,8 +85,7 @@ stdenv.mkDerivation rec {
   ];
 
   postPatch = ''
-    sed -i -e 's|\./bin/just-mr.py|${python3}/bin/python3 ./bin/just-mr.py|' bin/bootstrap.py
-    sed -i -e 's|#!/usr/bin/env python3|#!${python3}/bin/python3|' bin/parallel-bootstrap-traverser.py
+    patchShebangs --build bin/just-mr.py bin/parallel-bootstrap-traverser.py
     jq '.repositories.protobuf.pkg_bootstrap.local_path = "${protobuf}"' etc/repos.in.json > etc/repos.in.json.patched
     mv etc/repos.in.json.patched etc/repos.in.json
     jq '.repositories.com_github_grpc_grpc.pkg_bootstrap.local_path = "${grpc}"' etc/repos.in.json > etc/repos.in.json.patched
@@ -141,7 +143,7 @@ stdenv.mkDerivation rec {
     ../build/out/bin/just install 'installed just-mr' -c ../build/build-conf.json -C ../build/repo-conf.json --output-dir ../build/out --local-build-root ../build/.just
 
     # convert man pages from Markdown to man
-    find "./share/man" -name "*.md" -exec sh -c '${pandoc}/bin/pandoc --standalone --to man -o "''${0%.md}" "''${0}"' {} \;
+    find "./share/man" -name "*.md" -exec sh -c 'pandoc --standalone --to man -o "''${0%.md}" "''${0}"' {} \;
 
     runHook postBuild
   '';
