From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flux9s: 1.4.5 -> 1.5.2
Date: Mon, 09 Nov 2026 22:37:00 +0000
Message-ID: <585744.patch.e15e4311dad2@nixpkgs.nixlore.dev>
In-Reply-To: <585744@nixpkgs.nixlore.dev>
References: <585744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585744/commits/e15e4311dad2887d8e31eeee3c4fd341466999df
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flux9s/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flux9s/package.nix b/pkgs/by-name/fl/flux9s/package.nix
index 70ac1a9f82a4..dcd531e8e7ad 100644
--- a/pkgs/by-name/fl/flux9s/package.nix
+++ b/pkgs/by-name/fl/flux9s/package.nix
@@ -6,25 +6,28 @@
   rustPlatform,
   versionCheckHook,
   nix-update-script,
+  cacert,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "flux9s";
-  version = "1.4.5";
+  version = "1.5.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "dgunzy";
     repo = "flux9s";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y1hj2zsIfTuqSS0mS2Zk4MOpU9LBM1uycY+9zHNPgdM=";
+    hash = "sha256-MFIqxynk1y628erWht5bsgyc7XQkTYzJytAcGjvry8w=";
   };
 
-  cargoHash = "sha256-jh+vzDufuF7dteDIuMF/8gRp5jIZy4m0HHSwJBAyJLE=";
+  cargoHash = "sha256-9iPOwmyfnAUGmI1HHgCO8wX+LvtGB1eiN8PuAKVJcw8=";
 
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ openssl ];
 
+  nativeCheckInputs = [ cacert ];
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
   versionCheckProgramArg = "version";
