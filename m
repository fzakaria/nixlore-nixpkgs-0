From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] m1ddc: fix build in sandbox
Date: Thu, 20 Nov 2025 01:42:05 +0000
Message-ID: <463348.patch.8b3a7a8706c2@nixpkgs.nixlore.dev>
In-Reply-To: <463348@nixpkgs.nixlore.dev>
References: <463348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463348/commits/8b3a7a8706c2a587032d855d3c65df1a742d1364
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/m1/m1ddc/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/m1/m1ddc/package.nix b/pkgs/by-name/m1/m1ddc/package.nix
index a3754efc6aea..45b67fc2ea35 100644
--- a/pkgs/by-name/m1/m1ddc/package.nix
+++ b/pkgs/by-name/m1/m1ddc/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   fetchFromGitHub,
   lib,
+  writableTmpDirAsHomeHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,6 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
 
+  nativeBuildInputs = [
+    writableTmpDirAsHomeHook
+  ];
+
   installPhase = ''
     runHook preInstall
     mkdir -p $out/bin
