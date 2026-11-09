From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rqbit: devendor aws-lc, dedup crypto lib, fix tests
Date: Mon, 09 Nov 2026 23:09:45 +0000
Message-ID: <585768.patch.85fb5d6030ab@nixpkgs.nixlore.dev>
In-Reply-To: <585768@nixpkgs.nixlore.dev>
References: <585768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585768/commits/85fb5d6030aba25d363780a780499cd6b9ec4032
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rq/rqbit/package.nix | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/rq/rqbit/package.nix b/pkgs/by-name/rq/rqbit/package.nix
index 0380d2f9aa76..3b5ff0a9e5b0 100644
--- a/pkgs/by-name/rq/rqbit/package.nix
+++ b/pkgs/by-name/rq/rqbit/package.nix
@@ -5,8 +5,8 @@
   fetchFromGitHub,
   installShellFiles,
   pkg-config,
-  openssl,
   aws-lc,
+  cacert,
   buildNpmPackage,
   nodejs,
   nix-update-script,
@@ -51,13 +51,19 @@ rustPlatform.buildRustPackage {
 
   nativeBuildInputs = [
     installShellFiles
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
+    pkg-config
+  ];
 
   buildInputs = [
     aws-lc
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ openssl ];
+  ];
+
+  # so we dont need openssl and aws-lc
+  buildNoDefaultFeatures = true;
+  buildFeatures = [
+    "rust-tls"
+    "webui"
+  ];
 
   preConfigure = ''
     mkdir -p crates/librqbit/webui/dist
@@ -76,19 +82,13 @@ rustPlatform.buildRustPackage {
     done
   '';
 
+  nativeCheckInputs = [ cacert ];
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
   doInstallCheck = true;
 
-  checkFlags = [
-    # skip these tests since they require internet access
-    "--skip=tests::e2e::test_e2e_download_tcp"
-    "--skip=tests::e2e::test_e2e_download_utp"
-    "--skip=tests::e2e_stream::test_e2e_stream"
-    "--skip=upnp_server_adapter::tests::test_browse"
-  ];
-
   # required by test `read_buf::tests::can_read_long_metainfo_correctlyv` in `aarch64-darwin`(sandbox=relaxed)
   __darwinAllowLocalNetworking = true;
 
