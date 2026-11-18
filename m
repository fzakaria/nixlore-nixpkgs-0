From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/20] owi: fix updateScript to match only release tags
Date: Wed, 18 Nov 2026 20:06:46 +0000
Message-ID: <590055.patch.ee83516b33a1@nixpkgs.nixlore.dev>
In-Reply-To: <590055@nixpkgs.nixlore.dev>
References: <590055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590055/commits/ee83516b33a19b66bae8acd550c2620b72593b45
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unstableGitUpdater uses the nearest git tag as the version prefix and fails unless it starts with a digit. The repository has a moving nightly tag next to the 0.1 and 0.2 releases, so the bot stops with "Last tag 'nightly' does not start with a digit". Match only tags that start with a digit (tagFormat). No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/ow/owi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ow/owi/package.nix b/pkgs/by-name/ow/owi/package.nix
index b8179936c51d..4136692982b5 100644
--- a/pkgs/by-name/ow/owi/package.nix
+++ b/pkgs/by-name/ow/owi/package.nix
@@ -78,7 +78,7 @@ ocamlPackages.buildDunePackage (finalAttrs: {
   doCheck = false;
 
   passthru = {
-    updateScript = unstableGitUpdater { };
+    updateScript = unstableGitUpdater { tagFormat = "[0-9]*"; };
     tests.rust =
       runCommand "owi-test-rust"
         {
