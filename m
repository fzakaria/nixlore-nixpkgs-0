From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart-cli: 0.15.5 -> 1.0.8
Date: Sat, 13 Jun 2026 12:38:00 +0000
Message-ID: <531352.patch.27a2b77a02b9@nixpkgs.nixlore.dev>
In-Reply-To: <531352@nixpkgs.nixlore.dev>
References: <531352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531352/commits/27a2b77a02b915449dbf00d78b169e1730991112
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be used during migration process between `0.15.x` to `0.16.x`

* CLI has been separated into it's own repository (stalwartlabs/cli)
  since `0.16.x`
* Add self as maintainer of package

changelog: https://github.com/stalwartlabs/cli/releases/tag/v1.0.8
diff: https://github.com/stalwartlabs/cli/compare/v1.0.0...v1.0.8

Related to: #511880
---
 pkgs/by-name/st/stalwart-cli/package.nix | 54 +++++++++++++++---------
 1 file changed, 33 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/st/stalwart-cli/package.nix b/pkgs/by-name/st/stalwart-cli/package.nix
index 4c03d8b3b512..296f0e45d95e 100644
--- a/pkgs/by-name/st/stalwart-cli/package.nix
+++ b/pkgs/by-name/st/stalwart-cli/package.nix
@@ -1,35 +1,47 @@
 {
   lib,
+  cacert,
+  fetchFromGitHub,
   rustPlatform,
   versionCheckHook,
-  stalwart,
 }:
-
-rustPlatform.buildRustPackage {
-  inherit (stalwart) src version cargoDeps;
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stalwart-cli";
-
-  cargoBuildFlags = [
-    "--package"
-    "stalwart-cli"
-  ];
-  cargoTestFlags = [
-    "--package"
-    "stalwart-cli"
-  ];
-
+  version = "1.0.8";
+  src = fetchFromGitHub {
+    owner = "stalwartlabs";
+    repo = "cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-teQB+6ZPEH3RXxG8WX4L67ckLCTYfMF4xaiz3S074b0=";
+  };
+  cargoHash = "sha256-yMfWFTXV1gXPqo2OOAN/Fkym9UiHjXDX0tAJOCF2p4U=";
+  __structuredAttrs = true;
+  # `Result::unwrap()` on an `Err` value: Network(reqwest::Error { kind: Builder, source: General("No CA certificates were loaded from the system") })
+  nativeCheckInputs = [ cacert ];
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
-
-  # Prerelease reports incorrect version
-  dontVersionCheck = true;
-
   meta = {
-    inherit (stalwart.meta) license homepage changelog;
-    description = "Stalwart Mail Server CLI";
+    description = "Stalwart Command Line Interface";
+    longDescription = ''
+      A schema-driven command line tool for administering Stalwart Mail and Collaboration Server over its JMAP API.
+
+      The tool fetches the server's schema on first use and derives every command, validation rule, and rendered view from it. The same binary works against any compatible Stalwart deployment without recompilation.
+    '';
+    homepage = "https://github.com/stalwartlabs/cli";
+    changelog = "https://github.com/stalwartlabs/cli/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.OR [
+      lib.licenses.agpl3Only
+      {
+        fullName = "Stalwart Enterprise License 2.0 (SELv2) Agreement";
+        url = "https://github.com/stalwartlabs/cli/blob/main/LICENSES/LicenseRef-SEL.txt";
+        free = false;
+        redistributable = false;
+      }
+    ];
     mainProgram = "stalwart-cli";
     maintainers = with lib.maintainers; [
       giomf
+      debtquity
     ];
   };
-}
+})
