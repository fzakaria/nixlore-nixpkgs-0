From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yyjson: fix pkg-config paths
Date: Fri, 21 Aug 2026 16:57:10 +0000
Message-ID: <555142.patch.dd672953e2a4@nixpkgs.nixlore.dev>
In-Reply-To: <555142@nixpkgs.nixlore.dev>
References: <555142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555142/commits/dd672953e2a4f763ef555aa95d3205d3ae904311
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yy/yyjson/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/yy/yyjson/package.nix b/pkgs/by-name/yy/yyjson/package.nix
index 613b71370b29..7e53479d06c2 100644
--- a/pkgs/by-name/yy/yyjson/package.nix
+++ b/pkgs/by-name/yy/yyjson/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
 }:
 
@@ -20,6 +21,14 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
   ];
 
+  patches = [
+    # https://github.com/ibireme/yyjson/pull/295
+    (fetchpatch {
+      url = "https://github.com/ibireme/yyjson/commit/bef00cb5fe1929944cc13dec13f0f23fa4ad568b.patch";
+      hash = "sha256-oRFN95sgLqiwCzxvC3G4CFsD6sJtI5NeBWp4/WeaKCc=";
+    })
+  ];
+
   meta = {
     description = "Fastest JSON library in C";
     homepage = "https://github.com/ibireme/yyjson";
