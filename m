From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leviculum: fix build, add missing dependency
Date: Mon, 09 Nov 2026 17:31:41 +0000
Message-ID: <585597.patch.cc3877c90cd8@nixpkgs.nixlore.dev>
In-Reply-To: <585597@nixpkgs.nixlore.dev>
References: <585597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585597/commits/cc3877c90cd851b6bcbb6a78590e224e00121b27
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leviculum/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/le/leviculum/package.nix b/pkgs/by-name/le/leviculum/package.nix
index c956c3816ed8..879459ddbf22 100644
--- a/pkgs/by-name/le/leviculum/package.nix
+++ b/pkgs/by-name/le/leviculum/package.nix
@@ -4,6 +4,7 @@
   fetchFromCodeberg,
   pkg-config,
   udev,
+  sqlite,
   versionCheckHook,
   nix-update-script,
 }:
@@ -29,6 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     udev
+    sqlite
   ];
 
   # Most of the tests are failing, I couldn't figure out how to fix them, so I disable them for now.
