From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 77/84] graphhopper: update after maven package update
Date: Mon, 19 Oct 2026 11:50:45 +0000
Message-ID: <575970.patch.ff1a6d59090a@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/ff1a6d59090aa9fbb9b7482a8d9e8478ca61a189
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: OpenCode (GLM-5.3-Flash)
---
 pkgs/by-name/gr/graphhopper/package.nix  | 8 +++++++-
 pkgs/by-name/gr/graphhopper/version.toml | 2 +-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/graphhopper/package.nix b/pkgs/by-name/gr/graphhopper/package.nix
index fe3572224f55..1c7477f130e7 100644
--- a/pkgs/by-name/gr/graphhopper/package.nix
+++ b/pkgs/by-name/gr/graphhopper/package.nix
@@ -89,8 +89,14 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
+    # maven >= 3.10 creates a .locks directory in the local repository even
+    # with --offline, which fails on the read-only store path of mvnDeps, so
+    # use a writable copy instead
+    cp -dpR ${mvnDeps}/.m2 ./.m2
+    chmod -R u+w ./.m2
+
     mvn package --offline \
-      -Dmaven.repo.local=${mvnDeps}/.m2 \
+      -Dmaven.repo.local=$PWD/.m2 \
       -DskipTests
 
     runHook postBuild
diff --git a/pkgs/by-name/gr/graphhopper/version.toml b/pkgs/by-name/gr/graphhopper/version.toml
index 32d4e9ebccef..c710f6c0f1b5 100644
--- a/pkgs/by-name/gr/graphhopper/version.toml
+++ b/pkgs/by-name/gr/graphhopper/version.toml
@@ -5,4 +5,4 @@ mapsBundle = "0.0.0-f171bcf55e447bf494348dd274cd377b73c951f6"
 [hash]
 src = "sha256-On4ovNr5MRRafpkhrpcKxRUgs5AwdtD5BD7AmC+iTj0="
 mapsBundle = "sha256-ehwWBIuYBwXu7W7uHYYuGl0lS4s6Tm5c4BfKPkY+w0A="
-mvnDeps = "sha256-Zarz0hFbiQ46cgvXGLt4IJ7YFIZRDXH1irHHOHxFsg4="
+mvnDeps = "sha256-dCqPqB6UTrJQyYJk/NvamD6sGK7sNeJ3FkGWxSKcBAk="
