From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] uutils-findutils: 0.10.0 -> 0.11.0
Date: Wed, 11 Nov 2026 21:45:39 +0000
Message-ID: <586920.patch.875de1a5ce9d@nixpkgs.nixlore.dev>
In-Reply-To: <586920@nixpkgs.nixlore.dev>
References: <586920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586920/commits/875de1a5ce9d86c821a490887019ad18053d756c
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-findutils/package.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/uu/uutils-findutils/package.nix b/pkgs/by-name/uu/uutils-findutils/package.nix
index 700fc620db5e..805c549c51e9 100644
--- a/pkgs/by-name/uu/uutils-findutils/package.nix
+++ b/pkgs/by-name/uu/uutils-findutils/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uutils-findutils";
-  version = "0.10.0";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "uutils";
     repo = "findutils";
     tag = finalAttrs.version;
-    hash = "sha256-0M3sOHVsIKG3rPthikommvKvHB1Q1RohogjS9LT5yU0=";
+    hash = "sha256-WtPo8gRg1OnBhde8cvHMVCNJ9HPCUQ6nQUNpeQVMHjo=";
   };
 
-  cargoHash = "sha256-6M3kLNtvZ1nsCAkVJExQBWV72Bf9Kq5iei7SVpYsYio=";
+  cargoHash = "sha256-+0haTOFy/QUI4jCedqyX7rCrpjSWutTSdLHKN1aLYdk=";
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -29,9 +29,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rm $out/bin/testing-commandline
   '';
 
-  checkFlags = [
+  checkFlags = map (t: "--skip=${t}") [
     # assertion failed: deps.get_output_as_string().contains("./test_data/simple/subdir")
-    "--skip=find::tests::test_find_newer_xy_before_changed_time"
+    "find::tests::test_find_newer_xy_before_changed_time"
+
+    # Rely on setuid permissions, which the nix restricts.
+    "find::matchers::printf::tests::test_printf_permissions"
+    "find::matchers::printf::tests::test_printf_permissions_precision_and_flags"
+    "find_ls_shows_file_type_and_special_bits"
+
+    # The explicitly configured PATH (`tools/bin`, /usr/bin`, `/bin`) does not guarantee an external `true` executable on NixOS.
+    "exec_accepts_relative_path_entries"
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
