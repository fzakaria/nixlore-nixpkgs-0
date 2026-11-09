From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termscp: 1.2.0 -> 1.2.2
Date: Mon, 09 Nov 2026 09:27:51 +0000
Message-ID: <585329.patch.730c434b08c1@nixpkgs.nixlore.dev>
In-Reply-To: <585329@nixpkgs.nixlore.dev>
References: <585329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585329/commits/730c434b08c10f10e8b1637fb22d51733ed2f2fa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/veeso/termscp/blob/v1.2.2/CHANGELOG.md
---
 pkgs/by-name/te/termscp/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/termscp/package.nix b/pkgs/by-name/te/termscp/package.nix
index 3bd6f4e46d99..29405f55d6b2 100644
--- a/pkgs/by-name/te/termscp/package.nix
+++ b/pkgs/by-name/te/termscp/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenvNoCC,
+  aws-lc,
   dbus,
   fetchFromGitHub,
   openssl,
@@ -13,20 +14,21 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "termscp";
-  version = "1.2.0";
+  version = "1.2.2";
 
   src = fetchFromGitHub {
     owner = "veeso";
     repo = "termscp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Rrb8ae+wpyHrRr4UHrUc7N+ytvI2OKmXmCWcnJOebJU=";
+    hash = "sha256-xH1ZWD3tl7e0bBgoTdbyQ5bHEzao2D3nNPEo3Qlp1ac=";
   };
 
-  cargoHash = "sha256-Var5ZnwX9OyCh+G6/5JF1K/IJR7nQ5508+B1akfsito=";
+  cargoHash = "sha256-xlIms/5NaxZjzPU76Ovln/XCtL9cFZFbjeiEceL8q0U=";
 
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
+    aws-lc
     dbus
     openssl
     samba
