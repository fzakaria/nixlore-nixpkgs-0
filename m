From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] m1ddc: fix build
Date: Thu, 20 Nov 2025 01:42:04 +0000
Message-ID: <463348.patch.66f3c63b5a60@nixpkgs.nixlore.dev>
In-Reply-To: <463348@nixpkgs.nixlore.dev>
References: <463348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463348/commits/66f3c63b5a6097c0da60261f60c1d9269b6d2e3e
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Presumably broken with recent stdenv update causing new deprecations
being errors. Suppress them.
---
 pkgs/by-name/m1/m1ddc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/m1/m1ddc/package.nix b/pkgs/by-name/m1/m1ddc/package.nix
index 51a2113fa17a..a3754efc6aea 100644
--- a/pkgs/by-name/m1/m1ddc/package.nix
+++ b/pkgs/by-name/m1/m1ddc/package.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
         --replace-fail kIOMainPortDefault kIOMasterPortDefault
   '';
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
+
   installPhase = ''
     runHook preInstall
     mkdir -p $out/bin
