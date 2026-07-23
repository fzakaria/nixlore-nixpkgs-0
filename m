From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] synergy: remove unused pcre dependency
Date: Thu, 23 Jul 2026 17:11:29 +0000
Message-ID: <544932.patch.5418f0c83cc0@nixpkgs.nixlore.dev>
In-Reply-To: <544932@nixpkgs.nixlore.dev>
References: <544932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544932/commits/5418f0c83cc06cca992bd616afcd5e210521e923
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

part of #356387
closes #532627

Validated using diffoscope, package output is identical with and without pcre other than store path.
---
 pkgs/by-name/sy/synergy/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/sy/synergy/package.nix b/pkgs/by-name/sy/synergy/package.nix
index 4d7917d4f9f3..326543d4872d 100644
--- a/pkgs/by-name/sy/synergy/package.nix
+++ b/pkgs/by-name/sy/synergy/package.nix
@@ -6,7 +6,6 @@
 
   cmake,
   openssl,
-  pcre,
   util-linux,
   libselinux,
   libsepol,
@@ -69,7 +68,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libsForQt5.qttools # Used for translations even when not building the GUI
     openssl
-    pcre
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     util-linux
