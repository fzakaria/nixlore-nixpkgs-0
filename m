From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bitwarden-cli: Delete sourcemaps before install
Date: Sun, 01 Nov 2026 20:18:09 +0000
Message-ID: <581914.patch.e2a208698fef@nixpkgs.nixlore.dev>
In-Reply-To: <581914@nixpkgs.nixlore.dev>
References: <581914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581914/commits/e2a208698fef2ff945fc82ee25506b107e1e2a9d
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves just over 50mb of closure size, and they are unneeded at runtime.
---
 pkgs/by-name/bi/bitwarden-cli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
index 40543fdf4639..a8601c4b1425 100644
--- a/pkgs/by-name/bi/bitwarden-cli/package.nix
+++ b/pkgs/by-name/bi/bitwarden-cli/package.nix
@@ -75,6 +75,8 @@ buildNpmPackage (finalAttrs: {
     shopt -u globstar
     # Save closure size by pruning all non-production dependencies before installation
     npm prune --omit=dev --offline --ignore-scripts --legacy-peer-deps
+    # Delete all JS sourcemaps, since they are unnneeded.
+    find . -type f -name '*.map' -delete
   '';
 
   postInstall = ''
