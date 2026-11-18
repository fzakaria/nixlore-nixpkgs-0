From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/23] cerberus: fix updateScript to keep the zero version
Date: Wed, 18 Nov 2026 18:19:08 +0000
Message-ID: <590018.patch.3917cb59b3cf@nixpkgs.nixlore.dev>
In-Reply-To: <590018@nixpkgs.nixlore.dev>
References: <590018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590018/commits/3917cb59b3cf85e41e6c96842928ca45dde0c898
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version is 0-unstable-DATE, but unstableGitUpdater uses the nearest git tag as the version prefix and fails unless it starts with a digit, so the bot stops with "Last tag 'cn-pin' does not start with a digit". Pass hardcodeZeroVersion = true to keep the 0-unstable-DATE format. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/ce/cerberus/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ce/cerberus/package.nix b/pkgs/by-name/ce/cerberus/package.nix
index 12a703b7063a..93bff53eca32 100644
--- a/pkgs/by-name/ce/cerberus/package.nix
+++ b/pkgs/by-name/ce/cerberus/package.nix
@@ -109,7 +109,10 @@ ocamlPackages.buildDunePackage (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = unstableGitUpdater { branch = "master"; };
+    updateScript = unstableGitUpdater {
+      hardcodeZeroVersion = true;
+      branch = "master";
+    };
 
     # Ensure it still runs after outside the container
     tests.version = testers.testVersion {
