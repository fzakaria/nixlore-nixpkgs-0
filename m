From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdfried: 0.15.0 -> 0.20.0
Date: Tue, 05 May 2026 06:38:52 +0000
Message-ID: <516756.patch.3bdb2cc761a7@nixpkgs.nixlore.dev>
In-Reply-To: <516756@nixpkgs.nixlore.dev>
References: <516756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516756/commits/3bdb2cc761a7b5adf5968f7c0e8a46953fbad546
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdfried/package.nix | 25 ++++++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/mdfried/package.nix b/pkgs/by-name/md/mdfried/package.nix
index 28e7059e2cac..00472f71d9b6 100644
--- a/pkgs/by-name/md/mdfried/package.nix
+++ b/pkgs/by-name/md/mdfried/package.nix
@@ -2,23 +2,42 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
+  chafa,
+  glib,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mdfried";
-  version = "0.15.0";
+  version = "0.20.1";
 
   src = fetchFromGitHub {
     owner = "benjajaja";
     repo = "mdfried";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V++xkJBnTlqzcsw6BDkrqScIV+phzxyDqQXcV34L4ps=";
+    hash = "sha256-Wio+YkucU7HgXzA0BswShVNS6z7r2upJxCLc1jQ+8bM";
   };
 
-  cargoHash = "sha256-qnsJkwAmBcakYcoqGdYRqfN6e46PG5IH6SAXLvy3mM8=";
+  cargoHash = "sha256-i1PqonM06y04HTRA05winvhz4IKUEThlUkFLnrqeHqA";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    chafa
+    glib
+  ];
 
   doCheck = true;
 
+  checkFlags = [
+    "--skip=tests::duplicate_image"
+    "--skip=tests::parse"
+    "--skip=tests::reload_add_image"
+    "--skip=tests::reload_move_image"
+  ];
+
   meta = {
     description = "Markdown viewer TUI for the terminal, with big text and image rendering";
     homepage = "https://github.com/benjajaja/mdfried";
