From: "phluxjr" <185956030+phluxjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] confy-tui: 3.1.1 -> 4.0.0
Date: Wed, 11 Nov 2026 01:17:56 +0000
Message-ID: <586512.patch.d0c672cba61a@nixpkgs.nixlore.dev>
In-Reply-To: <586512@nixpkgs.nixlore.dev>
References: <586512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586512/commits/d0c672cba61a17ea7315bf3ef48f15550e9aeeb0
X-GitHub-Login: phluxjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/confy-tui/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/confy-tui/package.nix b/pkgs/by-name/co/confy-tui/package.nix
index 323ab728f753..793aa413ee37 100644
--- a/pkgs/by-name/co/confy-tui/package.nix
+++ b/pkgs/by-name/co/confy-tui/package.nix
@@ -2,11 +2,13 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  openssl,
+  pkg-config,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "confy-tui";
-  version = "3.1.1";
+  version = "4.0.0";
 
   __structuredAttrs = true;
 
@@ -14,10 +16,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "phluxjr";
     repo = "confy";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-SFcRMJn8AfNdLnBHEDQ9MVUiTo/8wmtEWwCKMgLTo74=";
+    hash = "sha256-7pyQphd+/wN7Y0+v0+lbCA9lwXTD97D/pzV+QVfKN6A=";
   };
 
-  cargoHash = "sha256-E4AK2WLwr7GEexM8JncfHoSBQxQ1OuCkro9jEq+9I4s=";
+  cargoHash = "sha256-/jkwIpkv0OMeBQQqJWkR1vJN3p9WgrD6yI2g4t7J8O4=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
 
   postInstall = ''
     install -Dm644 confy.1 $out/share/man/man1/confy.1
