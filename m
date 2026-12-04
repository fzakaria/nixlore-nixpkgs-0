From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] linux-pam: 1.7.2 -> 1.7.3
Date: Fri, 04 Dec 2026 11:45:06 +0000
Message-ID: <597473.patch.f872d33fd8f7@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/f872d33fd8f767c6072296dad05c1e977513513c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114506.ZRI8AqB0MiJTIwNN_kdp6Cd5EgMVonmHs2J9ElOC7qM@z>

(cherry picked from commit da11e2726a0b7a7b9b3514b4771a0078d22b007e)
---
 pkgs/by-name/li/linux-pam/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/li/linux-pam/package.nix b/pkgs/by-name/li/linux-pam/package.nix
index d660c4b17d2b..c52cf94b86de 100644
--- a/pkgs/by-name/li/linux-pam/package.nix
+++ b/pkgs/by-name/li/linux-pam/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPackages,
   fetchFromGitHub,
-  fetchpatch,
   flex,
   db4,
   gettext,
@@ -38,25 +37,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "linux-pam";
-  version = "1.7.2";
+  version = "1.7.3";
 
   src = fetchFromGitHub {
     owner = "linux-pam";
     repo = "linux-pam";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V3XQqolinh+MqUefMDYJF9zP4fBJTHc7YKN+NEGjx1g=";
+    hash = "sha256-K/LgnUNQSInQRNOxkw46yOOXhjd7zIV2T6GB1KrYZso=";
   };
 
   __structuredAttrs = true;
 
-  patches = [
-    (fetchpatch {
-      name = "secure-opendir-fix-error-handling.patch";
-      url = "https://github.com/linux-pam/linux-pam/commit/dd62bac17221911106de165607c6925ea54b18d1.patch?full_index=1";
-      hash = "sha256-ddgDYdVfdXfTaMFV1hO3RJX9w1NHmE7yi3PxsHOdpvY=";
-    })
-  ]
-  ++ lib.optionals withSelinux [
+  patches = lib.optionals withSelinux [
     ./selinux-lockdir.patch
   ];
 
