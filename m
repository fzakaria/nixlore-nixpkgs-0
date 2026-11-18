From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/20] neuropil: fix updateScript url and version regex
Date: Wed, 18 Nov 2026 20:06:42 +0000
Message-ID: <590055.patch.75b10274680f@nixpkgs.nixlore.dev>
In-Reply-To: <590055@nixpkgs.nixlore.dev>
References: <590055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590055/commits/75b10274680f937c9055841a3343bc304c93d5c7
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source is a fetchFromGitLab with fetchSubmodules, so src.url is a git URL and nix-update cannot tell where to look for versions; it stops with "Please specify the version". Give it the GitLab API archive URL of the project. The release tags are neuropil_x.y.z (next to a plain 1.1.0 tag and the moving latest tags), so match only those. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/ne/neuropil/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/neuropil/package.nix b/pkgs/by-name/ne/neuropil/package.nix
index dae2cc864fb9..c0a820ec8b8d 100644
--- a/pkgs/by-name/ne/neuropil/package.nix
+++ b/pkgs/by-name/ne/neuropil/package.nix
@@ -104,7 +104,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontStrip = withDebug;
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--url=https://gitlab.com/api/v4/projects/pi-lar%2Fneuropil/repository/archive.tar.gz?sha=HEAD"
+      "--version-regex=^neuropil_(\\d+\\.\\d+\\.\\d+)$"
+    ];
+  };
   passthru.customPython = python3.withPackages (p: [
     p.requests
   ]);
