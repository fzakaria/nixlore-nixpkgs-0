From: "phluxjr" <185956030+phluxjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] the cat drug a rat in.. (update confy for rust rewrite + v3.1.0)
Date: Mon, 10 Aug 2026 12:50:00 +0000
Message-ID: <551134.patch.2fe403c59124@nixpkgs.nixlore.dev>
In-Reply-To: <551134@nixpkgs.nixlore.dev>
References: <551134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551134/commits/2fe403c59124b098aa331e50863aafc6bdb19939
X-GitHub-Login: phluxjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update the package.nix to build for rust rather than python and build the v3.1.0 version
---
 pkgs/by-name/co/confy-tui/package.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/co/confy-tui/package.nix b/pkgs/by-name/co/confy-tui/package.nix
index ea852b704127..683b2837d355 100644
--- a/pkgs/by-name/co/confy-tui/package.nix
+++ b/pkgs/by-name/co/confy-tui/package.nix
@@ -1,25 +1,21 @@
 {
   lib,
-  python3Packages,
+  rustPlatform,
   fetchFromGitHub,
 }:
 
-python3Packages.buildPythonApplication (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "confy-tui";
-  version = "3.0.0";
-  pyproject = true;
-  __structuredAttrs = true;
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "phluxjr";
     repo = "confy";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-yhzmkIPrOckDxoB10RBX5ul/rYzVKtU6l6O1Zm69e9c=";
+    hash = "sha256-nm7ghQ3SbcGXr/cVeCZCI0h9EbvrrMc9/lLP7Rs59Uw=";
   };
 
-  build-system = [
-    python3Packages.hatchling
-  ];
+  cargoHash = "sha256-E4AK2WLwr7GEexM8JncfHoSBQxQ1OuCkro9jEq+9I4s=";
 
   postInstall = ''
     install -Dm644 confy.1 $out/share/man/man1/confy.1
