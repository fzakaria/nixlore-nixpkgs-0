From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prek: 0.4.13 -> 0.4.14
Date: Tue, 18 Aug 2026 11:41:31 +0000
Message-ID: <553890.patch.ca357a28de3d@nixpkgs.nixlore.dev>
In-Reply-To: <553890@nixpkgs.nixlore.dev>
References: <553890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553890/commits/ca357a28de3dbe69b123725067d338d3cb2f8cda
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/j178/prek/compare/v0.4.13...v0.4.14

Changelog: https://github.com/j178/prek/blob/v0.4.14/CHANGELOG.md
---
 pkgs/by-name/pr/prek/package.nix | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/pr/prek/package.nix b/pkgs/by-name/pr/prek/package.nix
index 0e82b7eb79b0..99bde6cb2329 100644
--- a/pkgs/by-name/pr/prek/package.nix
+++ b/pkgs/by-name/pr/prek/package.nix
@@ -4,36 +4,28 @@
   fetchFromGitHub,
   rustPlatform,
   installShellFiles,
-  git,
-  uv,
-  python312,
   versionCheckHook,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "prek";
-  version = "0.4.13";
+  version = "0.4.14";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "j178";
     repo = "prek";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zxsSQ6omRF94AeiRDGZ9jFt8jSwJpkAW5aWHh2t42Mc=";
+    hash = "sha256-Zu7EGt/4GoUK02NkuCJbUBiluhHGMB/hLr/FL4oEY20=";
   };
 
-  cargoHash = "sha256-cNTmqG1ZbdOX8FIZZalEjxpCqTaHC4NslqOO8+M9kYU=";
+  cargoHash = "sha256-s+l7xMf+TiEi5TgrQqP7c4SczdnFFRFpFOOVdBXAmwM=";
 
   nativeBuildInputs = [
     installShellFiles
   ];
 
-  nativeCheckInputs = [
-    git
-    python312
-    uv
-  ];
-
   # many tests just do not work, as they require network access
   # best to disable all, as the upstream already tests everything
   doCheck = false;
