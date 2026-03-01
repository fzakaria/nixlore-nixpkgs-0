From: "Lu Wang" <rebmit@rebmit.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cinny-{unwrapped,desktop}: disable nixpkgs-update
Date: Sun, 01 Mar 2026 01:28:26 +0000
Message-ID: <495382.patch.42db017b8328@nixpkgs.nixlore.dev>
In-Reply-To: <495382@nixpkgs.nixlore.dev>
References: <495382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495382/commits/42db017b8328cea79c3940737fb2a187b56f4813
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b31c77de0e574593d9472a7cd1857e3f03cf686e)
---
 pkgs/by-name/ci/cinny-desktop/package.nix   | 1 +
 pkgs/by-name/ci/cinny-unwrapped/package.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/by-name/ci/cinny-desktop/package.nix b/pkgs/by-name/ci/cinny-desktop/package.nix
index 0024b9094e44..65334c049b05 100644
--- a/pkgs/by-name/ci/cinny-desktop/package.nix
+++ b/pkgs/by-name/ci/cinny-desktop/package.nix
@@ -20,6 +20,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # We have to be using the same version as cinny-web or this isn't going to work.
   version = "4.10.5";
 
+  # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "cinnyapp";
     repo = "cinny-desktop";
diff --git a/pkgs/by-name/ci/cinny-unwrapped/package.nix b/pkgs/by-name/ci/cinny-unwrapped/package.nix
index 004c56de2af0..f55428608294 100644
--- a/pkgs/by-name/ci/cinny-unwrapped/package.nix
+++ b/pkgs/by-name/ci/cinny-unwrapped/package.nix
@@ -17,6 +17,7 @@ buildNpmPackage rec {
   # Remember to update cinny-desktop when bumping this version.
   version = "4.10.5";
 
+  # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "cinnyapp";
     repo = "cinny";
