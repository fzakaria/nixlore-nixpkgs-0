From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psmisc: enable strictDeps, enable structuredAttrs, modernize
Date: Wed, 09 Dec 2026 23:04:29 +0000
Message-ID: <600082.patch.4feaa66f11bf@nixpkgs.nixlore.dev>
In-Reply-To: <600082@nixpkgs.nixlore.dev>
References: <600082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600082/commits/4feaa66f11bf92714815c8370284f970d056f0c9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psmisc/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ps/psmisc/package.nix b/pkgs/by-name/ps/psmisc/package.nix
index 1631783396f3..b5c26d58cc97 100644
--- a/pkgs/by-name/ps/psmisc/package.nix
+++ b/pkgs/by-name/ps/psmisc/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitLab {
     owner = "psmisc";
     repo = "psmisc";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-49YpdIh0DxLHfxos4sw1HUkV0XQBqmm4M9b0T4eN2xI=";
   };
 
@@ -26,6 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [ ncurses ];
 
+  strictDeps = true;
+
   preConfigure =
     lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
       # Goes past the rpl_malloc linking failure
@@ -37,6 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
       ./autogen.sh
     '';
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://gitlab.com/psmisc/psmisc";
     description = "Set of small useful utilities that use the proc filesystem (such as fuser, killall and pstree)";
