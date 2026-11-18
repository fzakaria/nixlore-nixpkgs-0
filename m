From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/23] c-ascii-render: fix updateScript to follow the branch
Date: Wed, 18 Nov 2026 17:49:07 +0000
Message-ID: <590011.patch.e1c119a7c8ca@nixpkgs.nixlore.dev>
In-Reply-To: <590011@nixpkgs.nixlore.dev>
References: <590011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590011/commits/e1c119a7c8ca9999a5ef30aeb26573352ca40e16
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is pinned to a commit (0-unstable-DATE) and the repository has no tags, so nix-update-script without arguments stops with "Please specify the version" and the update bot skips it. Pass --version=branch. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/c-/c-ascii-render/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/c-/c-ascii-render/package.nix b/pkgs/by-name/c-/c-ascii-render/package.nix
index 2fba0f3691ce..e1baa3bd7b11 100644
--- a/pkgs/by-name/c-/c-ascii-render/package.nix
+++ b/pkgs/by-name/c-/c-ascii-render/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation {
     # otherwise does not find SIGWINCH
     + lib.optionalString stdenv.hostPlatform.isDarwin " -D_DARWIN_C_SOURCE";
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
   meta = {
     description = "Simple ASCII Render using Pure C";
