From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jsonschema-cli: use system aws-lc
Date: Wed, 07 Oct 2026 12:34:10 +0000
Message-ID: <571300.patch.75396e39b773@nixpkgs.nixlore.dev>
In-Reply-To: <571300@nixpkgs.nixlore.dev>
References: <571300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571300/commits/75396e39b773e3547191d7ab6f049906441cbba8
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AWS_LC_SYS_USE_SYSTEM appears to be available since aws-lc-sys 0.42.0,
so this change should work with jsonschema-cli 0.58.6 or later.

aws-lc-sys version mappings:
0.41.0: https://crates.io/crates/jsonschema-cli/0.58.5/code/Cargo.lock#L138-L148
0.45.0: https://crates.io/crates/jsonschema-cli/0.58.6/code/Cargo.lock#L138-L149
---
 pkgs/by-name/js/jsonschema-cli/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/js/jsonschema-cli/package.nix b/pkgs/by-name/js/jsonschema-cli/package.nix
index aff4f1214a6b..03a24d54c4ee 100644
--- a/pkgs/by-name/js/jsonschema-cli/package.nix
+++ b/pkgs/by-name/js/jsonschema-cli/package.nix
@@ -2,6 +2,8 @@
   lib,
   fetchCrate,
   rustPlatform,
+  pkg-config,
+  aws-lc,
   cacert,
   versionCheckHook,
   nix-update-script,
@@ -20,6 +22,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-aAuBbdAgO9AW2TtHyVsR0o0DOZYZ7ixaGQRQS4eeFl4=";
 
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+  ];
+
+  env = {
+    AWS_LC_SYS_USE_SYSTEM = true;
+  };
+
   preCheck = ''
     export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
   '';
