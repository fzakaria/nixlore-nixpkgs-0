From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jfmt: rename attribute to jfmt-rs
Date: Sat, 17 Oct 2026 14:45:08 +0000
Message-ID: <575288.patch.e5cf1200de21@nixpkgs.nixlore.dev>
In-Reply-To: <575288@nixpkgs.nixlore.dev>
References: <575288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575288/commits/e5cf1200de21474cbb7d6cd4d0f7b4cc1ca2df3c
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: whispers <whispersofthedawn@duck.com>
---
 pkgs/by-name/jf/jfmt-rs/package.nix | 29 +++++++++++++++++++++++++++++
 pkgs/by-name/jf/jfmt/package.nix    | 28 ----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 3 files changed, 30 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/by-name/jf/jfmt-rs/package.nix
 delete mode 100644 pkgs/by-name/jf/jfmt/package.nix

diff --git a/pkgs/by-name/jf/jfmt-rs/package.nix b/pkgs/by-name/jf/jfmt-rs/package.nix
new file mode 100644
index 000000000000..7769bc8ba633
--- /dev/null
+++ b/pkgs/by-name/jf/jfmt-rs/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "jfmt";
+  version = "1.2.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "skilly-lily";
+    repo = "jfmt.rs";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-X3wk669G07BTPAT5xGbAfIu2Qk90aaJIi1CLmOnSG80=";
+  };
+
+  cargoHash = "sha256-skLK+jYeR0FPxD1fVswiOWyKpzu5/qL5mk69bLEmxic=";
+
+  meta = {
+    description = "CLI utility to format json files";
+    mainProgram = "jfmt";
+    homepage = "https://github.com/skilly-lily/jfmt.rs";
+    changelog = "https://github.com/skilly-lily/jfmt.rs/blob/${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.psibi ];
+  };
+})
diff --git a/pkgs/by-name/jf/jfmt/package.nix b/pkgs/by-name/jf/jfmt/package.nix
deleted file mode 100644
index 0709603f886a..000000000000
--- a/pkgs/by-name/jf/jfmt/package.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "jfmt";
-  version = "1.2.1";
-
-  src = fetchFromGitHub {
-    owner = "skilly-lily";
-    repo = "jfmt.rs";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-X3wk669G07BTPAT5xGbAfIu2Qk90aaJIi1CLmOnSG80=";
-  };
-
-  cargoHash = "sha256-skLK+jYeR0FPxD1fVswiOWyKpzu5/qL5mk69bLEmxic=";
-
-  meta = {
-    description = "CLI utility to format json files";
-    mainProgram = "jfmt";
-    homepage = "https://github.com/skilly-lily/jfmt.rs";
-    changelog = "https://github.com/skilly-lily/jfmt.rs/blob/${finalAttrs.version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.psibi ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f00fe51c3537..b5fcbe1d19fe 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1282,6 +1282,7 @@ mapAliases {
   jesec-rtorrent = throw "'jesec-rtorrent' has been removed due to lack of maintenance upstream."; # Added 2025-11-20
   jetty_11 = throw "'jetty_11' has been removed as it has reached end of life. Please migrate to 'jetty_12'."; # Added 2026-08-04
   jextract-21 = throw "'jextract-21' has been removed due to lack of maintenance upstream. Please use 'jextract'"; # Added 2026-05-13
+  jfmt = warnAlias "'jfmt' has been renamed to 'jfmt-rs' to avoid ambiguity with other packages of the same name" jfmt-rs; # Added 2026-10-17
   jhentai = throw "'jhentai' has been removed, as it is unmaintained"; # Added 2026-01-25
   jikespg = throw "'jikespg' has been removed due to lack of maintenance upstream."; # Added 2025-06-10
   jing = jing-trang; # Added 2025-09-18
