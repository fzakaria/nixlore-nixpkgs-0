From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbgpd: use openbsd mirror
Date: Mon, 11 May 2026 13:27:53 +0000
Message-ID: <519029.patch.30f479ee5edb@nixpkgs.nixlore.dev>
In-Reply-To: <519029@nixpkgs.nixlore.dev>
References: <519029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519029/commits/30f479ee5edbbe43536491d45b32f320c3ddb6d8
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit replaces the use of cdn.openbsd.org with `mirror://openbsd`,
similar to other OpenBSD software in the tree such as LibreSSL,
OpenNTPD, OpenSSH, etc.
---
 pkgs/by-name/op/openbgpd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openbgpd/package.nix b/pkgs/by-name/op/openbgpd/package.nix
index 069bfa8b5cc9..fa2b1254c90f 100644
--- a/pkgs/by-name/op/openbgpd/package.nix
+++ b/pkgs/by-name/op/openbgpd/package.nix
@@ -12,7 +12,7 @@ clangStdenv.mkDerivation (finalAttrs: {
   version = "9.1";
 
   src = fetchurl {
-    url = "https://cdn.openbsd.org/pub/OpenBSD/OpenBGPD/openbgpd-${finalAttrs.version}.tar.gz";
+    url = "mirror://openbsd/OpenBGPD/openbgpd-${finalAttrs.version}.tar.gz";
     hash = "sha256-GUUYWBGdRplN/4zyfQYzMpzULyi6Oou1pfz0Zexem8M=";
   };
 
