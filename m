From: "Michael Williams" <michael.williams@brighter-applications.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Changes: - Making sourceRoot less ambiguous
Date: Sat, 06 Sep 2025 00:59:44 +0000
Message-ID: <440557.patch.09bffd1f798e@nixpkgs.nixlore.dev>
In-Reply-To: <440557@nixpkgs.nixlore.dev>
References: <440557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440557/commits/09bffd1f798ea1454170c5cd07af9af503dba122
X-GitHub-Login: Michael-K-Williams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edhm-ui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/edhm-ui/package.nix b/pkgs/by-name/ed/edhm-ui/package.nix
index ef2ecb817c99..7737557bbb12 100644
--- a/pkgs/by-name/ed/edhm-ui/package.nix
+++ b/pkgs/by-name/ed/edhm-ui/package.nix
@@ -87,13 +87,13 @@ stdenv.mkDerivation rec {
     xorg.libxshmfence
   ];
 
-  sourceRoot = ".";
+  sourceRoot = "edhm-ui-v3-linux-x64";
 
   installPhase = ''
     runHook preInstall
 
     mkdir -p $out/opt/edhm-ui
-    cp -r edhm-ui-v3-linux-x64/* $out/opt/edhm-ui/
+    cp -r * $out/opt/edhm-ui/
 
     # Make the main executable... executable
     chmod +x $out/opt/edhm-ui/edhm-ui-v3
