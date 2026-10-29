From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matter-compiler: drop
Date: Thu, 29 Oct 2026 14:35:27 +0000
Message-ID: <580541.patch.d8616475529a@nixpkgs.nixlore.dev>
In-Reply-To: <580541@nixpkgs.nixlore.dev>
References: <580541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580541/commits/d8616475529a17607a98db9beead89dc349a2141
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matter-compiler/Gemfile      |  3 ---
 pkgs/by-name/ma/matter-compiler/Gemfile.lock | 13 -----------
 pkgs/by-name/ma/matter-compiler/gemset.nix   | 12 ----------
 pkgs/by-name/ma/matter-compiler/package.nix  | 24 --------------------
 pkgs/top-level/aliases.nix                   |  1 +
 5 files changed, 1 insertion(+), 52 deletions(-)
 delete mode 100644 pkgs/by-name/ma/matter-compiler/Gemfile
 delete mode 100644 pkgs/by-name/ma/matter-compiler/Gemfile.lock
 delete mode 100644 pkgs/by-name/ma/matter-compiler/gemset.nix
 delete mode 100644 pkgs/by-name/ma/matter-compiler/package.nix

diff --git a/pkgs/by-name/ma/matter-compiler/Gemfile b/pkgs/by-name/ma/matter-compiler/Gemfile
deleted file mode 100644
index 21ec23452055..000000000000
--- a/pkgs/by-name/ma/matter-compiler/Gemfile
+++ /dev/null
@@ -1,3 +0,0 @@
-source "https://rubygems.org"
-
-gem 'matter_compiler'
diff --git a/pkgs/by-name/ma/matter-compiler/Gemfile.lock b/pkgs/by-name/ma/matter-compiler/Gemfile.lock
deleted file mode 100644
index b6be030c592b..000000000000
--- a/pkgs/by-name/ma/matter-compiler/Gemfile.lock
+++ /dev/null
@@ -1,13 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    matter_compiler (0.5.1)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  matter_compiler
-
-BUNDLED WITH
-   2.6.9
diff --git a/pkgs/by-name/ma/matter-compiler/gemset.nix b/pkgs/by-name/ma/matter-compiler/gemset.nix
deleted file mode 100644
index 739f664a7dc6..000000000000
--- a/pkgs/by-name/ma/matter-compiler/gemset.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{
-  matter_compiler = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "16501zdiqxk34v2d0nlbwrcrjm6g57hrsmsw0crwssn29v5zbykf";
-      type = "gem";
-    };
-    version = "0.5.1";
-  };
-}
diff --git a/pkgs/by-name/ma/matter-compiler/package.nix b/pkgs/by-name/ma/matter-compiler/package.nix
deleted file mode 100644
index 5941b4a73e74..000000000000
--- a/pkgs/by-name/ma/matter-compiler/package.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  lib,
-  bundlerApp,
-  bundlerUpdateScript,
-}:
-
-bundlerApp {
-  pname = "matter_compiler";
-  gemdir = ./.;
-  exes = [ "matter_compiler" ];
-
-  passthru.updateScript = bundlerUpdateScript "matter-compiler";
-
-  meta = {
-    description = ''
-      Matter Compiler is an API Blueprint AST Media Types to API Blueprint conversion tool.
-      It composes an API blueprint from its serialized AST media-type.
-    '';
-    homepage = "https://github.com/apiaryio/matter_compiler/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ nicknovitski ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6c02614a53c3..bfc2bc03263b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1785,6 +1785,7 @@ mapAliases {
   matrix-gtk-theme = throw "'matrix-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   matrix-synapse-tools.rust-synapse-compress-state = throw "'matrix-synapse-tools.rust-synapse-compress-state' has been renamed to/replaced by 'rust-synapse-compress-state'"; # Converted to throw 2025-10-27
   matrix-synapse-tools.synadm = throw "'matrix-synapse-tools.synadm' has been renamed to/replaced by 'synadm'"; # Converted to throw 2025-10-27
+  matter-compiler = throw "'matter-compiler' has been removed as it was archived upstream in 2019."; # Added 2026-10-29
   mbedtls_2 = throw "'mbedtls_2' has been removed as it reached its end of life. Migrate to 'mbedtls'.";
   mcomix3 = throw "'mcomix3' has been renamed to/replaced by 'mcomix'"; # Converted to throw 2025-10-27
   mcphost = throw "'mcphost' has been removed as it was marked discontinued upstream"; # Added 2026-07-08
