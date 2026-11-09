From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rqbit: 9.0.1 -> 9.1.0
Date: Mon, 09 Nov 2026 00:36:08 +0000
Message-ID: <585197.patch.2143b772715f@nixpkgs.nixlore.dev>
In-Reply-To: <585197@nixpkgs.nixlore.dev>
References: <585197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585197/commits/2143b772715fcae946ac18b56bd46e2b01a7d5f9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rq/rqbit/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rq/rqbit/package.nix b/pkgs/by-name/rq/rqbit/package.nix
index 0f4ce2c66b8f..368ae13937c6 100644
--- a/pkgs/by-name/rq/rqbit/package.nix
+++ b/pkgs/by-name/rq/rqbit/package.nix
@@ -8,6 +8,7 @@
   openssl,
   buildNpmPackage,
   nodejs,
+  cacert,
   nix-update-script,
   nixosTests,
   versionCheckHook,
@@ -15,13 +16,13 @@
 let
   pname = "rqbit";
 
-  version = "9.0.1";
+  version = "9.1.0";
 
   src = fetchFromGitHub {
     owner = "ikatson";
     repo = "rqbit";
     rev = "v${version}";
-    hash = "sha256-biF8AtHl2aYdxmuu0UNqN3Id2R0WoCOb5nKpdhCnKNY=";
+    hash = "sha256-qY40Yx+OyiwNP/pht0RFMJhgcFsKPz4rymUmANEJOBw=";
   };
 
   rqbit-webui = buildNpmPackage {
@@ -46,7 +47,7 @@ in
 rustPlatform.buildRustPackage {
   inherit pname version src;
 
-  cargoHash = "sha256-BnHAv1PnsNmqVNxiA7KRHvl89cHISUMhITQ8DZu73zA=";
+  cargoHash = "sha256-nG2phD/dwNxas5fGtSqtRxpAniXjv1KbvVDuRF7fiSg=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -77,6 +78,9 @@ rustPlatform.buildRustPackage {
   ];
   doInstallCheck = true;
 
+  # Required by test `tests::e2e_padded_files::test_e2e_download_duplicate_pad_filenames`
+  nativeCheckInputs = [ cacert ];
+
   checkFlags = [
     # skip these tests since they require internet access
     "--skip=tests::e2e::test_e2e_download_tcp"
