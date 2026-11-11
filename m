From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trinity: 1.9-unstable-2026-04-11 -> 1.9-unstable-2026-11-11
Date: Wed, 11 Nov 2026 14:49:26 +0000
Message-ID: <586759.patch.8b1b6a2e2dbe@nixpkgs.nixlore.dev>
In-Reply-To: <586759@nixpkgs.nixlore.dev>
References: <586759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586759/commits/8b1b6a2e2dbebbb2e297778fab9c5c3e860b71ea
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old revision includes `linux/atmsvc.h` and uses `ATM_ADDPARTY`, which newer kernel headers no longer provide, so the build fails. Upstream removed the ATM signaling ioctls and guards the remaining ones with `#ifdef`.

Diff: https://github.com/kernelslacker/trinity/compare/4ecfd4492750cc7a92e0ccba197a308c5456b564...20d79b6d8e1531a40d164642125fa364904fa4ae

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/tr/trinity/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trinity/package.nix b/pkgs/by-name/tr/trinity/package.nix
index 27d7977c7e45..c85a5cef363f 100644
--- a/pkgs/by-name/tr/trinity/package.nix
+++ b/pkgs/by-name/tr/trinity/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "trinity";
-  version = "1.9-unstable-2026-04-11";
+  version = "1.9-unstable-2026-11-11";
 
   src = fetchFromGitHub {
     owner = "kernelslacker";
     repo = "trinity";
-    rev = "4ecfd4492750cc7a92e0ccba197a308c5456b564";
-    hash = "sha256-4n44ZqA7T9SoQdUwXa4LJIDwyU91rV0lRMGiQqxTn1c=";
+    rev = "20d79b6d8e1531a40d164642125fa364904fa4ae";
+    hash = "sha256-/myfP9dfHkDhqbVdeIbid8L8z4U/+f0VufMGOv5rRRU=";
   };
 
   postPatch = ''
