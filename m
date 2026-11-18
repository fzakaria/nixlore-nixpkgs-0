From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/23] roddhjav-apparmor-rules: fix updateScript tag prefix
Date: Wed, 18 Nov 2026 18:19:12 +0000
Message-ID: <590018.patch.b0dc9b46a0ba@nixpkgs.nixlore.dev>
In-Reply-To: <590018@nixpkgs.nixlore.dev>
References: <590018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590018/commits/b0dc9b46a0ba3f0ae3ba8c669acc22fd1c440f00
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream tags releases as v<version>, but unstableGitUpdater expects the nearest git tag to start with a digit, so the bot stops with "Last tag 'v0.4915.0' does not start with a digit". Set tagPrefix = "v", so the next version is 0.4915.0-unstable-DATE. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/ro/roddhjav-apparmor-rules/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/roddhjav-apparmor-rules/package.nix b/pkgs/by-name/ro/roddhjav-apparmor-rules/package.nix
index 408bfe92a9c6..fec46d032080 100644
--- a/pkgs/by-name/ro/roddhjav-apparmor-rules/package.nix
+++ b/pkgs/by-name/ro/roddhjav-apparmor-rules/package.nix
@@ -26,7 +26,7 @@ stdenvNoCC.mkDerivation {
     runHook postInstall
   '';
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
 
   meta = {
     homepage = "https://github.com/roddhjav/apparmor.d";
