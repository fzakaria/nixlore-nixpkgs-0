From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] shelfmark: add BUILD_VERSION and RELEASE_VERSION
Date: Wed, 01 Apr 2026 21:20:15 +0000
Message-ID: <505822.patch.a2f531c35cce@nixpkgs.nixlore.dev>
In-Reply-To: <505822@nixpkgs.nixlore.dev>
References: <505822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505822/commits/a2f531c35cce70a00913fc2902993e28918b3294
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes the versions actually show up in the webui
---
 pkgs/by-name/sh/shelfmark/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sh/shelfmark/package.nix b/pkgs/by-name/sh/shelfmark/package.nix
index ba31f52e4623..3add1bdfeacc 100644
--- a/pkgs/by-name/sh/shelfmark/package.nix
+++ b/pkgs/by-name/sh/shelfmark/package.nix
@@ -58,6 +58,11 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
   ];
 
+  env = {
+    RELEASE_VERSION = finalAttrs.src.tag;
+    BUILD_VERSION = finalAttrs.src.tag;
+  };
+
   pythonPath = pythonDeps;
 
   installPhase = ''
