From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtraceevent: fix update-bot error
Date: Tue, 17 Mar 2026 16:44:46 +0000
Message-ID: <500768.patch.52c949ec4d06@nixpkgs.nixlore.dev>
In-Reply-To: <500768@nixpkgs.nixlore.dev>
References: <500768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500768/commits/52c949ec4d060cc959854a40437513caf718db65
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The udpate-bot complains about the used version number:
https://nixpkgs-update-logs.nix-community.org/libtraceevent/2026-03-17.log

The tag present in the upstream repository is 1.9.0, not 1.9. I'm not
sure how could the previous derivation work, but perhaps the tag
"libtraceevent-1.9" was deleted from the repository and replaced with
the 1.9.0 after the source was cached by cache.nixos.org.

Fix the version number to match upstream and also update fetchgit
argument from rev to tag, which is the preferred way nowadays.
---
 pkgs/by-name/li/libtraceevent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libtraceevent/package.nix b/pkgs/by-name/li/libtraceevent/package.nix
index 0e4f075a3905..74825f37cc0c 100644
--- a/pkgs/by-name/li/libtraceevent/package.nix
+++ b/pkgs/by-name/li/libtraceevent/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libtraceevent";
-  version = "1.9";
+  version = "1.9.0";
 
   src = fetchgit {
     url = "https://git.kernel.org/pub/scm/libs/libtrace/libtraceevent.git";
-    rev = "libtraceevent-${finalAttrs.version}";
+    tag = "libtraceevent-${finalAttrs.version}";
     hash = "sha256-4KuF+UNMWxfxXYVlS0cBY5/p242UQ/NoRRVK+wmn04E=";
   };
 
