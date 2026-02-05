From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] ser2net: 4.6.7 -> 4.6.10
Date: Thu, 05 Feb 2026 16:51:47 +0000
Message-ID: <487343.patch.b12291efdda7@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/b12291efdda704b6242093ccdf9afa81c2339230
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/cminyard/ser2net/releases/tag/v4.6.10

Added a new libxcrypt dependency, which presumably blocked automated
package bumps by r-ryantm.

Signed-off-by: Rouven Czerwinski <rouven@czerwinskis.de>
---
 pkgs/by-name/se/ser2net/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/ser2net/package.nix b/pkgs/by-name/se/ser2net/package.nix
index 67897882bb2f..b372c09a9381 100644
--- a/pkgs/by-name/se/ser2net/package.nix
+++ b/pkgs/by-name/se/ser2net/package.nix
@@ -4,6 +4,7 @@
   gensio,
   lib,
   libyaml,
+  libxcrypt,
   nix-update-script,
   pkg-config,
   stdenv,
@@ -11,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ser2net";
-  version = "4.6.7";
+  version = "4.6.10";
 
   src = fetchFromGitHub {
     owner = "cminyard";
     repo = "ser2net";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Axo3qa+QoBqFOLkxA6ZnEYu0M1p9LSM9h/oS8JsdwOY=";
+    hash = "sha256-cUbrb2x2qg3n8sLiZziaFlvHe02q7OIiAUOz7WWcK90=";
   };
 
   passthru = {
@@ -32,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gensio
     libyaml
+    libxcrypt
   ];
 
   meta = {
