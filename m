From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] lutok: fix updateScript to skip beta and rc tags
Date: Wed, 18 Nov 2026 20:06:54 +0000
Message-ID: <590055.patch.f9969d2c8635@nixpkgs.nixlore.dev>
In-Reply-To: <590055@nixpkgs.nixlore.dev>
References: <590055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590055/commits/f9969d2c86359627d5a1ba213295d4dcf1be2785
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The repository has lutok-0.6.3-rc1 and -beta tags next to the releases, and gitUpdater takes the highest tag, so the bot tried to update to the release candidate 0.6.3-rc1. Ignore -beta and -rc tags. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/lu/lutok/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lu/lutok/package.nix b/pkgs/by-name/lu/lutok/package.nix
index d112e086fc47..586513deb0b5 100644
--- a/pkgs/by-name/lu/lutok/package.nix
+++ b/pkgs/by-name/lu/lutok/package.nix
@@ -75,7 +75,10 @@ lib.fix (
     checkInputs = [ atf' ];
     nativeCheckInputs = [ kyua' ];
 
-    passthru.updateScript = gitUpdater { rev-prefix = "lutok-"; };
+    passthru.updateScript = gitUpdater {
+      rev-prefix = "lutok-";
+      ignoredVersions = "-(beta|rc)[0-9]*$";
+    };
 
     __structuredAttrs = true;
 
