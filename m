From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/23] ophis: fix updateScript to strip the v tag prefix
Date: Wed, 18 Nov 2026 18:19:06 +0000
Message-ID: <590018.patch.05850aacbdf2@nixpkgs.nixlore.dev>
In-Reply-To: <590018@nixpkgs.nixlore.dev>
References: <590018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590018/commits/05850aacbdf2753aa344df6ddb088c4f3f192c61
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unstableGitUpdater uses the nearest git tag as the version prefix and fails unless it starts with a digit. The release tags are v-prefixed (v1.2.3), so the bot stops with "Last tag 'v1.2.3' does not start with a digit". Pass tagPrefix = "v". No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/op/ophis/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/ophis/package.nix b/pkgs/by-name/op/ophis/package.nix
index d453bc01a247..5e44445f97bb 100644
--- a/pkgs/by-name/op/ophis/package.nix
+++ b/pkgs/by-name/op/ophis/package.nix
@@ -21,7 +21,7 @@ let
     build-system = [ python3Packages.setuptools ];
 
     passthru = {
-      updateScript = unstableGitUpdater { };
+      updateScript = unstableGitUpdater { tagPrefix = "v"; };
     };
 
     meta = {
