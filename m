From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] numr: add missing check dependency and skip broken test
Date: Sat, 07 Nov 2026 18:13:35 +0000
Message-ID: <584618.patch.2f466fb84c8f@nixpkgs.nixlore.dev>
In-Reply-To: <584618@nixpkgs.nixlore.dev>
References: <584618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584618/commits/2f466fb84c8ff299dd0fbc4c87abd36783645dc6
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numr/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/nu/numr/package.nix b/pkgs/by-name/nu/numr/package.nix
index 5878c30c8ed8..86f13e659a3d 100644
--- a/pkgs/by-name/nu/numr/package.nix
+++ b/pkgs/by-name/nu/numr/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   pkg-config,
   aws-lc,
+  cacert,
   versionCheckHook,
   nix-update-script,
 }:
@@ -28,12 +29,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=fetch::tests::test_build_crypto_prices_request_skips_api_key_for_non_coingecko_url"
     "--skip=fetch::tests::test_build_crypto_prices_request_uses_demo_api_key_header"
     "--skip=fetch::tests::test_build_crypto_prices_request_uses_pro_api_key_header"
+    # "Operation not permitted"
+    "--skip=persistence::tests::private_overwrite_preserves_file_and_existing_directory_modes"
   ];
 
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ aws-lc ];
 
+  # "No CA certificates were loaded from the system"
+  nativeCheckInputs = [ cacert ];
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
