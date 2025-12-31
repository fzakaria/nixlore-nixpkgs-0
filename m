From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotherside: fix build with cmake4
Date: Wed, 31 Dec 2025 16:18:26 +0000
Message-ID: <475653.patch.bff4243699bf@nixpkgs.nixlore.dev>
In-Reply-To: <475653@nixpkgs.nixlore.dev>
References: <475653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475653/commits/bff4243699bfe7df57fa1cc4a1c07062e1b072a6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d4f6eb01535ae8be79c72b6abcd8b7c156f49ef4)
---
 pkgs/by-name/do/dotherside/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/do/dotherside/package.nix b/pkgs/by-name/do/dotherside/package.nix
index 45d3ea221f5e..436f59be6e5b 100644
--- a/pkgs/by-name/do/dotherside/package.nix
+++ b/pkgs/by-name/do/dotherside/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   libsForQt5,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,6 +23,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-o6RMjJz9vtfCsm+F9UYIiYPEaQn+6EU5jOTLhNHCwo4=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "bump-minimal-cmake-required-version.patch";
+      url = "https://github.com/filcuc/dotherside/commit/56cb910b368ad0f8ef1f18ef52d46ab8136ca5d6.patch?full_index=1";
+      hash = "sha256-xPMfSbTI8HWK6UYYFPATsz29lKbunm43JnaageTBZeY=";
+    })
+  ];
+
   buildInputs = [
     libsForQt5.qtbase
     libsForQt5.qtquickcontrols2
