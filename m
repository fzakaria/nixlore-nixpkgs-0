From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] burn-central-cli: 0.4.2 -> 0.7.0, rename to tracel-cli
Date: Wed, 04 Nov 2026 22:40:16 +0000
Message-ID: <583356.patch.09ecb607868a@nixpkgs.nixlore.dev>
In-Reply-To: <583356@nixpkgs.nixlore.dev>
References: <583356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583356/commits/09ecb607868ada5d8fcfb9b19a5e79d0d00e7e1e
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/burn-central-cli/package.nix | 56 ------------------
 pkgs/by-name/tr/tracel-cli/package.nix       | 61 ++++++++++++++++++++
 pkgs/top-level/aliases.nix                   |  1 +
 3 files changed, 62 insertions(+), 56 deletions(-)
 delete mode 100644 pkgs/by-name/bu/burn-central-cli/package.nix
 create mode 100644 pkgs/by-name/tr/tracel-cli/package.nix

diff --git a/pkgs/by-name/bu/burn-central-cli/package.nix b/pkgs/by-name/bu/burn-central-cli/package.nix
deleted file mode 100644
index c6cbebc0e49c..000000000000
--- a/pkgs/by-name/bu/burn-central-cli/package.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  openssl,
-  zlib,
-  nix-update-script,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "burn-central-cli";
-  version = "0.4.2";
-
-  src = fetchFromGitHub {
-    owner = "tracel-ai";
-    repo = "tracel-cli";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-1QXlN1cq5MKZAPgGx5mnf8Jy7o4CnKJDKi0sSith6n0=";
-  };
-
-  __structuredAttrs = true;
-
-  buildAndTestSubdir = "crates/burn-central-cli";
-
-  cargoHash = "sha256-c0DfH5wtm/aiK8Mcf7xqVqnFzByMKkbspF1reeGZNJw=";
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    openssl
-    # Pulled in by flate2
-    zlib
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Command-line tool for interacting with Burn Central";
-    longDescription = ''
-      The Burn Central CLI (burn) is the command-line tool for interacting
-      with Burn Central, the centralized platform for experiment tracking,
-      model sharing, and deployment for Burn users.
-    '';
-    homepage = "https://github.com/tracel-ai/tracel-cli";
-    changelog = "https://github.com/tracel-ai/tracel-cli/releases/tag/v${finalAttrs.version}";
-    license = with lib.licenses; [
-      mit
-      asl20
-    ];
-    maintainers = with lib.maintainers; [ kilyanni ];
-    mainProgram = "burn";
-  };
-})
diff --git a/pkgs/by-name/tr/tracel-cli/package.nix b/pkgs/by-name/tr/tracel-cli/package.nix
new file mode 100644
index 000000000000..578f0eb52263
--- /dev/null
+++ b/pkgs/by-name/tr/tracel-cli/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  aws-lc,
+  openssl,
+  zlib,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tracel-cli";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "tracel-ai";
+    repo = "tracel-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-j+qnzz0tUdOtJJ00f4yWJZ5EK6hMRTtFlQR6arnD1Oo=";
+  };
+
+  __structuredAttrs = true;
+
+  buildAndTestSubdir = "crates/tracel-cli";
+
+  cargoHash = "sha256-Pg7hPw2yx8o/ncbLg3ZgPzLbzhcb8ih74XCv227OWwc=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+    openssl
+    # Pulled in by flate2
+    zlib
+  ];
+
+  # For tests that compare stdout stuff
+  env.NO_COLOR = "1";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command-line tool for interacting with Burn Central";
+    longDescription = ''
+      The Burn Central CLI (burn) is the command-line tool for interacting
+      with Burn Central, the centralized platform for experiment tracking,
+      model sharing, and deployment for Burn users.
+    '';
+    homepage = "https://github.com/tracel-ai/tracel-cli";
+    changelog = "https://github.com/tracel-ai/tracel-cli/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ kilyanni ];
+    mainProgram = "tracel";
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index be2c4a82576b..1069d3d780e7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -474,6 +474,7 @@ mapAliases {
   buildPlatform = warnAlias "'buildPlatform' has been renamed to/replaced by 'stdenv.buildPlatform'" stdenv.buildPlatform; # Converted to warning 2025-10-28
   buildXenPackage = throw "'buildXenPackage' has been removed as a custom Xen build can now be achieved by simply overriding 'xen'."; # Added 2025-05-12
   bullet-roboschool = throw "'bullet-roboschool' has been removed as its build was broken and it was deprecated with its last update in 2019."; # Added 2025-11-15
+  burn-central-cli = warnAlias "'burn-central-cli' has been renamed to 'tracel-cli'" tracel-cli; # Added 2026-11-04
   bwidget = throw "'bwidget' has been renamed to/replaced by 'tclPackages.bwidget'"; # Converted to throw 2025-10-27
   bzip2_1_1 = throw "'bzip2_1_1' has been removed as it was an unmaintained 2020 snapshot with no remaining users; use 'bzip2' instead"; # Added 2026-05-31
   bzrtp = throw "'bzrtp' has been moved to 'linphonePackages.bzrtp'"; # Added 2025-09-20
