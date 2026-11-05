From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devenv: fix Darwin build
Date: Thu, 05 Nov 2026 11:54:46 +0000
Message-ID: <583589.patch.adcf0f4edf15@nixpkgs.nixlore.dev>
In-Reply-To: <583589@nixpkgs.nixlore.dev>
References: <583589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583589/commits/adcf0f4edf150e2c68776658b625e7a7fa99d9e6
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport cachix/nix's fix for ignored nodiscard results, which fail to
compile with Darwin's Clang and -Werror=unused-result.

Patch the source before constructing the Nix components to preserve the
numeric version expected by nix-bindings-rust.

https://github.com/NixOS/nixpkgs/pull/580394#issuecomment-6651051083

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/de/devenv/package.nix | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
index c9b2dadf7bb3..51ce6dd49771 100644
--- a/pkgs/by-name/de/devenv/package.nix
+++ b/pkgs/by-name/de/devenv/package.nix
@@ -2,7 +2,9 @@
   lib,
   stdenv,
   useMoldLinker,
+  applyPatches,
   fetchFromGitHub,
+  fetchpatch,
   gitMinimal,
   makeBinaryWrapper,
   cmake,
@@ -32,12 +34,23 @@ let
   devenvNixVersion = "2.35";
   devenvNixRev = "2a2ff1045ef7361212d7eac0c062534538968de6";
 
-  devenvNixSrc = fetchFromGitHub {
+  # Patch the source directly to keep Nix's version parseable by nix-bindings.
+  devenvNixSrc = applyPatches {
     name = "devenv-nix-${devenvNixVersion}-source";
-    owner = "cachix";
-    repo = "nix";
-    rev = devenvNixRev;
-    hash = "sha256-1CSuPNIbGyL2JJjOVg0KU7NWst1yZ6iXGDkiN/3bY5o=";
+    src = fetchFromGitHub {
+      name = "devenv-nix-${devenvNixVersion}-source";
+      owner = "cachix";
+      repo = "nix";
+      rev = devenvNixRev;
+      hash = "sha256-1CSuPNIbGyL2JJjOVg0KU7NWst1yZ6iXGDkiN/3bY5o=";
+    };
+    # Fix ignored nodiscard results when building the pinned Nix fork on Darwin.
+    patches = [
+      (fetchpatch {
+        url = "https://github.com/cachix/nix/commit/34f5e5824de5025c63895ac64457c3a077548fb4.patch";
+        hash = "sha256-bYLhGWpAxyLd50HHt6s7sVlkDEFAJ72Z5fcfWeYxCOo=";
+      })
+    ];
   };
 
   nix_components = (nixVersions.nixComponents_git.overrideSource devenvNixSrc).overrideScope (
