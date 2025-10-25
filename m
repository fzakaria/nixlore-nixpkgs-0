From: "myypo" <nikirsmcgl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postgres-lsp: rename to postgres-language-server
Date: Sat, 25 Oct 2025 06:24:37 +0000
Message-ID: <455465.patch.f7716b24d0fe@nixpkgs.nixlore.dev>
In-Reply-To: <455465@nixpkgs.nixlore.dev>
References: <455465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455465/commits/f7716b24d0fead530002e719bde68a87e057a665
X-GitHub-Login: myypo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../po/postgres-language-server/package.nix   | 62 +++++++++++++++++++
 pkgs/by-name/po/postgres-lsp/package.nix      | 62 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 63 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/by-name/po/postgres-language-server/package.nix
 delete mode 100644 pkgs/by-name/po/postgres-lsp/package.nix

diff --git a/pkgs/by-name/po/postgres-language-server/package.nix b/pkgs/by-name/po/postgres-language-server/package.nix
new file mode 100644
index 000000000000..290bc26f02f7
--- /dev/null
+++ b/pkgs/by-name/po/postgres-language-server/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  rustPlatform,
+  fetchgit,
+  rust-jemalloc-sys,
+  tree-sitter,
+  nodejs,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "postgres-language-server";
+  version = "0.16.1";
+
+  src = fetchgit {
+    url = "https://github.com/supabase-community/postgres-language-server";
+    tag = finalAttrs.version;
+    hash = "sha256-zdFgfZ9GtZObn839kkAIT71bBt7YHs28qkAWlp3k7kw=";
+    fetchSubmodules = true;
+  };
+
+  cargoHash = "sha256-psgo5/tDHaQd0dkiD/3uhrKuxlOBLi/xG4x3gVPLZbw=";
+
+  nativeBuildInputs = [
+    rustPlatform.bindgenHook
+
+    # Required to build the custom tree-sitter grammar
+    # https://github.com/supabase-community/postgres-language-server/blob/main/crates/pgt_treesitter_grammar/grammar.js
+    tree-sitter
+    nodejs
+  ];
+
+  buildInputs = [
+    rust-jemalloc-sys
+  ];
+
+  env = {
+    SQLX_OFFLINE = 1;
+
+    # As specified in the upstream: https://github.com/supabase-community/postgres-language-server/blob/main/.github/workflows/release.yml
+    RUSTFLAGS = "-C strip=symbols -C codegen-units=1";
+    PGT_VERSION = finalAttrs.version;
+  };
+
+  cargoBuildFlags = [ "-p=pgt_cli" ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+  checkFlags = [
+    # Tries to write to the file system relatively to the current path
+    "--skip=syntax_error"
+    # Requires a database connection
+    "--skip=test_cli_check_command"
+  ];
+
+  meta = {
+    description = "Tools and language server for Postgres";
+    homepage = "https://pg-language-server.com";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      figsoda
+      myypo
+    ];
+    mainProgram = "postgres-language-server";
+  };
+})
diff --git a/pkgs/by-name/po/postgres-lsp/package.nix b/pkgs/by-name/po/postgres-lsp/package.nix
deleted file mode 100644
index c505ec0a5f6f..000000000000
--- a/pkgs/by-name/po/postgres-lsp/package.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchgit,
-  rust-jemalloc-sys,
-  tree-sitter,
-  nodejs,
-}:
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "postgres-lsp";
-  version = "0.16.1";
-
-  src = fetchgit {
-    url = "https://github.com/supabase-community/postgres-language-server";
-    tag = finalAttrs.version;
-    hash = "sha256-zdFgfZ9GtZObn839kkAIT71bBt7YHs28qkAWlp3k7kw=";
-    fetchSubmodules = true;
-  };
-
-  cargoHash = "sha256-psgo5/tDHaQd0dkiD/3uhrKuxlOBLi/xG4x3gVPLZbw=";
-
-  nativeBuildInputs = [
-    rustPlatform.bindgenHook
-
-    # Required to build the custom tree-sitter grammar
-    # https://github.com/supabase-community/postgres-language-server/blob/main/crates/pgt_treesitter_grammar/grammar.js
-    tree-sitter
-    nodejs
-  ];
-
-  buildInputs = [
-    rust-jemalloc-sys
-  ];
-
-  env = {
-    SQLX_OFFLINE = 1;
-
-    # As specified in the upstream: https://github.com/supabase-community/postgres-language-server/blob/main/.github/workflows/release.yml
-    RUSTFLAGS = "-C strip=symbols -C codegen-units=1";
-    PGT_VERSION = finalAttrs.version;
-  };
-
-  cargoBuildFlags = [ "-p=pgt_cli" ];
-  cargoTestFlags = finalAttrs.cargoBuildFlags;
-  checkFlags = [
-    # Tries to write to the file system relatively to the current path
-    "--skip=syntax_error"
-    # Requires a database connection
-    "--skip=test_cli_check_command"
-  ];
-
-  meta = {
-    description = "Tools and language server for Postgres";
-    homepage = "https://pg-language-server.com";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      figsoda
-      myypo
-    ];
-    mainProgram = "postgres-language-server";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f40183e4d867..a2fe24a88240 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1214,6 +1214,7 @@ mapAliases {
   posterazor = throw "posterazor was removed due to numerous vulnerabilities in freeimage"; # Added 2025-10-23
   postfixadmin = throw "'postfixadmin' has been removed due to lack of maintenance and missing support for PHP >8.1"; # Added 2025-10-03
   postgis = throw "'postgis' has been removed. Use 'postgresqlPackages.postgis' instead."; # Added 2025-07-19
+  postgres-lsp = lib.warnOnInstantiate "'postgres-lsp' has been renamed to 'postgres-language-server'" postgres-language-server; # Added 2025-10-28
   postgresql13JitPackages = throw "'postgresql13JitPackages' has been renamed to/replaced by 'postgresql13Packages'"; # Converted to throw 2025-10-27
   postgresql14JitPackages = throw "'postgresql14JitPackages' has been renamed to/replaced by 'postgresql14Packages'"; # Converted to throw 2025-10-27
   postgresql15JitPackages = throw "'postgresql15JitPackages' has been renamed to/replaced by 'postgresql15Packages'"; # Converted to throw 2025-10-27
