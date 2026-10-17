From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixel: 4.1.0 -> 5.1.1
Date: Sat, 17 Oct 2026 20:37:58 +0000
Message-ID: <575389.patch.1cc1f966e988@nixpkgs.nixlore.dev>
In-Reply-To: <575389@nixpkgs.nixlore.dev>
References: <575389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575389/commits/1cc1f966e988dcd320ef26c2a04b2c82d8be451f
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5, Claude Sonnet 5.5)
---
 pkgs/by-name/ni/nixel/package.nix | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ni/nixel/package.nix b/pkgs/by-name/ni/nixel/package.nix
index c544f0aab132..3463ee2d8e3e 100644
--- a/pkgs/by-name/ni/nixel/package.nix
+++ b/pkgs/by-name/ni/nixel/package.nix
@@ -8,31 +8,39 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nixel";
-  version = "4.1.0";
+  version = "5.1.1";
 
   src = fetchFromGitHub {
     owner = "kamadorueda";
     repo = "nixel";
     rev = finalAttrs.version;
-    sha256 = "sha256-dQ3wzBTjteqk9rju+FMAO+ydimnGu24Y2DEDLX/P+1A=";
+    hash = "sha256-wIXZd8iujLqbgbV+abWmIfjDgQ8i6nyE5jTAs3OczXM=";
   };
 
-  cargoHash = "sha256-X/O1Lg1llyRz+d5MC1xO4qKU1+mDIlZhgj6qQ9kLH4k=";
+  cargoHash = "sha256-y0xqMLvtYmmEArpCF1JN5RSaIV/udNKf1xSBM4XyV8M=";
+
+  nativeBuildInputs = [ rustPlatform.bindgenHook ];
+
+  # bindgen 0.63 (locked in Cargo.lock) does not emit functions declared
+  # inside `extern "C" {}` blocks in C++ mode, so `ffi::parse` is missing.
+  # The definition in src/utils.cc keeps `extern "C"`, so linking is unchanged.
+  postPatch = ''
+    substituteInPlace src/types.hh \
+      --replace-fail 'extern "C" {' "" \
+      --replace-fail 'size_t len);
+    }' 'size_t len);'
+  '';
 
-  # Package requires a non reproducible submodule
-  # https://github.com/kamadorueda/nixel/blob/2873bd84bf4fc540d0ae8af062e109cc9ad40454/.gitmodules#L7
-  doCheck = false;
-  #
   # Let's test it runs
   passthru.tests = {
     version = testers.testVersion { package = nixel; };
   };
 
   meta = {
-    description = "Lexer, Parser, Abstract Syntax Tree and Concrete Syntax Tree for the Nix Expressions Language";
+    description = "Parser for the Nix Expressions Language";
     mainProgram = "nixel";
     homepage = "https://github.com/kamadorueda/nixel";
-    license = lib.licenses.agpl3Only;
+    license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ kamadorueda ];
   };
 })
