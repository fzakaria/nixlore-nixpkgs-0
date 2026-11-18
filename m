From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/23] ripes: fix updateScript to strip the v tag prefix
Date: Wed, 18 Nov 2026 18:19:07 +0000
Message-ID: <590018.patch.3a12a33455fb@nixpkgs.nixlore.dev>
In-Reply-To: <590018@nixpkgs.nixlore.dev>
References: <590018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590018/commits/3a12a33455fb2661418e254ef70630875f2366ec
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unstableGitUpdater uses the nearest git tag as the version prefix and fails unless it starts with a digit. The repository has tags that are not releases, and the release tags are v-prefixed, so the bot stops with "Last tag ... does not start with a digit". Match only the release tags (tagFormat = "v[0-9]*") and strip the prefix (tagPrefix = "v"). No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/ri/ripes/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ri/ripes/package.nix b/pkgs/by-name/ri/ripes/package.nix
index 2417682f0591..ed616dde3b7b 100644
--- a/pkgs/by-name/ri/ripes/package.nix
+++ b/pkgs/by-name/ri/ripes/package.nix
@@ -62,7 +62,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = unstableGitUpdater {
+    tagPrefix = "v";
+    tagFormat = "v[0-9]*";
+  };
 
   meta = {
     description = "Graphical processor simulator and assembly editor for the RISC-V ISA";
