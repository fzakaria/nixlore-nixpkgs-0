From: "phluxjr" <noreply@phluxjr.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] confy-tui: 3.0.0 -> 3.1.0
Date: Mon, 10 Aug 2026 13:10:45 +0000
Message-ID: <551139.patch.5a20f0e8bfb2@nixpkgs.nixlore.dev>
In-Reply-To: <551139@nixpkgs.nixlore.dev>
References: <551139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551139/commits/5a20f0e8bfb2505ac20c25f8f6d5fd827339f322
X-GitHub-Login: phluxjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/confy-tui/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/co/confy-tui/package.nix b/pkgs/by-name/co/confy-tui/package.nix
index ea852b704127..396f103d9b33 100644
--- a/pkgs/by-name/co/confy-tui/package.nix
+++ b/pkgs/by-name/co/confy-tui/package.nix
@@ -1,25 +1,23 @@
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
+  version = "3.1.0";
+
   __structuredAttrs = true;
 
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
