From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] draupnir: 3.1.0 -> 3.2.0
Date: Wed, 25 Nov 2026 11:30:13 +0000
Message-ID: <593000.patch.53b34b512a47@nixpkgs.nixlore.dev>
In-Reply-To: <593000@nixpkgs.nixlore.dev>
References: <593000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593000/commits/53b34b512a4742af96848e485f7331e3c9a479c6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/the-draupnir-project/Draupnir/releases/tag/v3.2.0
(cherry picked from commit c0b659ede4c13fc38cc8858dbf10dcd2deebe3bb)
---
 pkgs/by-name/dr/draupnir/package.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
index 83e8de422918..e72642c0faab 100644
--- a/pkgs/by-name/dr/draupnir/package.nix
+++ b/pkgs/by-name/dr/draupnir/package.nix
@@ -21,13 +21,13 @@ in
 
 buildNpmPackage (finalAttrs: {
   pname = "draupnir";
-  version = "3.1.0";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
     owner = "the-draupnir-project";
     repo = "Draupnir";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-e6d9z5dkJg4ZpkN+yJFr8J8RWl9tcAhEYTOM+9413Ok=";
+    hash = "sha256-OcP7Zf6HgoUQksKUyg2GM6ztLkLNylJW3o6ZVpQrgWQ=";
   };
 
   nativeBuildInputs = [
@@ -37,14 +37,9 @@ buildNpmPackage (finalAttrs: {
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin cctools.libtool;
 
-  patches = [
-    (fetchpatch2 {
-      url = "https://github.com/the-draupnir-project/Draupnir/commit/4e63164046153c656050c6d0a325c79f1492153a.patch?full_index=1";
-      hash = "sha256-dVG0BAE8pATfGdcHvTV8jTC+OQP0gMB7v396MtJlG4o=";
-    })
-  ];
+  npmDepsHash = "sha256-pn8oyi0mx8N/NmBUaQqArNzOVOMilf0lp9gNbNKROI0=";
 
-  npmDepsHash = "sha256-7WAfSFfPQJ9d/U9hk5wypasSoU2JwkoCq/nKAnzFf1o=";
+  npmFlags = [ "--ignore-scripts" ];
 
   preBuild = ''
     # install proper version and branch info
