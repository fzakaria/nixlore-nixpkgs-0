From: "Vincent Bernat" <vincent@bernat.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monolith: 2.10.1 -> 2.12.0
Date: Sat, 31 Oct 2026 21:04:58 +0000
Message-ID: <581538.patch.79034dc222bc@nixpkgs.nixlore.dev>
In-Reply-To: <581538@nixpkgs.nixlore.dev>
References: <581538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581538/commits/79034dc222bc4394193560338fc2b698ea83411b
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monolith/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/mo/monolith/package.nix b/pkgs/by-name/mo/monolith/package.nix
index 8b1887f7ff38..a9980be4ec54 100644
--- a/pkgs/by-name/mo/monolith/package.nix
+++ b/pkgs/by-name/mo/monolith/package.nix
@@ -4,35 +4,36 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
-  openssl,
+  aws-lc,
+  cacert,
   libiconv,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "monolith";
-  version = "2.10.1";
+  version = "2.12.0";
 
   src = fetchFromGitHub {
     owner = "Y2Z";
     repo = "monolith";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-7D/r9/uY1JcShKgfNUGVTn8P5kUAwUIa/xBbhpReeNw=";
+    hash = "sha256-YBfKqOX4auA3+LCq5aKfPNBmmVVCJHJI1H6lCw1g6O4=";
   };
 
-  cargoHash = "sha256-rIwlNXe7me3Ehj1EIYiOYo12FQqovmZT0ui58gFRWWw=";
-
-  env.OPENSSL_NO_VENDOR = true;
+  cargoHash = "sha256-oHHNDcZUqEgKGrHxADgjVMKpXdcpOH84NaKUDiX0FM4=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
-    openssl
+    aws-lc
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     libiconv
   ];
 
-  checkFlags = [ "--skip=tests::cli" ];
+  nativeCheckInputs = [ cacert ];
+
+  __darwinAllowLocalNetworking = true;
 
   passthru.updateScript = nix-update-script { };
 
