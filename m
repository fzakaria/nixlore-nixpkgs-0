From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remodel: drop
Date: Fri, 08 May 2026 01:48:20 +0000
Message-ID: <517888.patch.c620a625eb78@nixpkgs.nixlore.dev>
In-Reply-To: <517888@nixpkgs.nixlore.dev>
References: <517888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517888/commits/c620a625eb78f1b3de473e509d7c9f97a4a0cf60
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

failing build: https://hydra.nixos.org/build/326899143
archived: https://github.com/rojo-rbx/remodel
zhf: https://github.com/NixOS/nixpkgs/issues/516381
---
 pkgs/by-name/re/remodel/package.nix | 42 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 pkgs/by-name/re/remodel/package.nix

diff --git a/pkgs/by-name/re/remodel/package.nix b/pkgs/by-name/re/remodel/package.nix
deleted file mode 100644
index 57001d3ec0c2..000000000000
--- a/pkgs/by-name/re/remodel/package.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-  pkg-config,
-  openssl,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "remodel";
-  version = "0.11.0";
-
-  src = fetchFromGitHub {
-    owner = "rojo-rbx";
-    repo = "remodel";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-tZ6ptGeNBULJaoFomMFN294wY8YUu1SrJh4UfOL/MnI=";
-  };
-
-  cargoHash = "sha256-41EkXciQZ7lGlD+gVlZEahrGPeEMmaIaiF7tYff9xXw=";
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    openssl
-  ];
-
-  meta = {
-    description = "Roblox file manipulation tool";
-    mainProgram = "remodel";
-    longDescription = ''
-      Remodel is a command line tool for manipulating Roblox files and the instances contained within them.
-    '';
-    homepage = "https://github.com/rojo-rbx/remodel";
-    downloadPage = "https://github.com/rojo-rbx/remodel/releases/tag/v${finalAttrs.version}";
-    changelog = "https://github.com/rojo-rbx/remodel/raw/v${finalAttrs.version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 92cd669ee0c1..60974f593798 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1804,6 +1804,7 @@ mapAliases {
   redpanda = throw "'redpanda' has been renamed to/replaced by 'redpanda-client'"; # Converted to throw 2025-10-27
   redshift-plasma-applet = throw "'redshift-plasma-applet' has been removed as it is obsolete and lacks maintenance upstream."; # Added 2025-11-09
   reiserfsprogs = throw "'reiserfsprogs' has been removed as ReiserFS has not been actively maintained for many years."; # Added 2025-11-13
+  remodel = throw "'remodel' has been removed because it was unmaintained upstream, deprecated in favor of 'lune'"; # Added 2026-05-08
   remotebox = throw "remotebox has been removed because it was unmaintained and broken for a long time"; # Added 2025-09-11
   resp-app = throw "'resp-app' has been replaced by 'redisinsight'"; # Added 2025-12-17
   responsively-app = throw "'responsively-app' has been removed due to lack of maintenance upstream."; # Added 2025-06-25
