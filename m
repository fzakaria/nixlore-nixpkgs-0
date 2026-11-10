From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart-vandelay: 1.0.14 -> 1.0.15
Date: Tue, 10 Nov 2026 00:06:55 +0000
Message-ID: <585788.patch.85a18b843ec1@nixpkgs.nixlore.dev>
In-Reply-To: <585788@nixpkgs.nixlore.dev>
References: <585788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585788/commits/85a18b843ec172d0bc8938177d033a4ad94ef3d3
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

change to rust build process require manually specifying system versions of dependencies

* diff: https://github.com/stalwartlabs/vandelay/compare/v1.0.14...v1.0.15
* changelog: https://github.com/stalwartlabs/vandelay/releases/tag/v1.0.15

Related: #537108
---
 pkgs/by-name/st/stalwart-vandelay/package.nix | 28 ++++++++++++++++---
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/stalwart-vandelay/package.nix b/pkgs/by-name/st/stalwart-vandelay/package.nix
index 88ddace05bd4..2e9bf65b58fb 100644
--- a/pkgs/by-name/st/stalwart-vandelay/package.nix
+++ b/pkgs/by-name/st/stalwart-vandelay/package.nix
@@ -1,30 +1,50 @@
 {
   lib,
-  cacert,
   fetchFromGitHub,
   nix-update-script,
   rustPlatform,
   versionCheckHook,
+
+  aws-lc,
+  cacert,
+  pkg-config,
+  sqlite,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vandelay";
-  version = "1.0.14";
+  version = "1.0.15";
+
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "vandelay";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NPqe2Ye6DrrhgFQCUkHYf+KR22DYt60QjFIwtUY692M=";
+    hash = "sha256-dOKnbdMwfJvVCGZWICfaVmMU+VHxVOodm7YDoSN6Kk0=";
   };
-  cargoHash = "sha256-GAhW4Shsj1XlZe0ade6zHNjPaTy0+tfokNDGz6NiXrs=";
+  cargoHash = "sha256-AAbNeKB0Msyud1H/3s6vgPmkDoIM2+t0exvLNYx/AM8=";
+
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+    sqlite
+  ];
+
   # called `Result::unwrap()` on an `Err` value: Tls("rustls platform verifier: unexpected error: No CA certificates were loaded from the system")
   nativeCheckInputs = [
     cacert
   ];
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
+
   passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "JMAP importer-exporter (and backup tool)";
     longDescription = ''
