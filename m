From: "Hritwik" <git@thorin.theoakenshield.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] filebrowser: 2.63.5 -> 2.63.14
Date: Sat, 13 Jun 2026 10:37:49 +0000
Message-ID: <531323.patch.36546b7cd3bf@nixpkgs.nixlore.dev>
In-Reply-To: <531323@nixpkgs.nixlore.dev>
References: <531323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531323/commits/36546b7cd3bf9c2324ef9766993ff16562c9529d
X-GitHub-Login: HritwikSinghal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #530744 to release-25.11. Bumps version and source hash only, keeping the existing buildNpmPackage frontend; the master-branch refactor (#528537) depends on pnpmBuildHook, which is not available on this release branch.

Addresses security fixes released upstream in filebrowser 2.63.6 (archive path traversal, login DoS, symlink scope escape, and public-share access-control bugs; see the project's GHSA security advisories).

(cherry picked from commit bd64720c1771d16e956e859c819f993a5eaa5088)
---
 pkgs/by-name/fi/filebrowser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/filebrowser/package.nix b/pkgs/by-name/fi/filebrowser/package.nix
index d44983cc8e8a..996e8e1047a0 100644
--- a/pkgs/by-name/fi/filebrowser/package.nix
+++ b/pkgs/by-name/fi/filebrowser/package.nix
@@ -12,13 +12,13 @@
 }:
 
 let
-  version = "2.63.5";
+  version = "2.63.14";
 
   src = fetchFromGitHub {
     owner = "filebrowser";
     repo = "filebrowser";
     rev = "v${version}";
-    hash = "sha256-/X/TztbZDC1hkRL97jkm6Ak8QmKFDMycekLl6NVPS0k=";
+    hash = "sha256-9CXHoQWr1RpTwFR8JRR72oQZxHrndTrnxYa6/0Z3Mk0=";
   };
 
   frontend = buildNpmPackage rec {
