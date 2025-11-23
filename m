From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] chawan: avoid enforcing mandoc
Date: Sun, 23 Nov 2025 12:45:45 +0000
Message-ID: <464253.patch.cffa3bc6b45c@nixpkgs.nixlore.dev>
In-Reply-To: <464253@nixpkgs.nixlore.dev>
References: <464253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464253/commits/cffa3bc6b45cd8c613ee91e9ace8497e0f3f0a5d
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: bptato <nincsnevem662@gmail.com>
---
 pkgs/by-name/ch/chawan/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/ch/chawan/package.nix b/pkgs/by-name/ch/chawan/package.nix
index 6c7a8a201f76..2d6b9feafd4f 100644
--- a/pkgs/by-name/ch/chawan/package.nix
+++ b/pkgs/by-name/ch/chawan/package.nix
@@ -5,7 +5,6 @@
   makeBinaryWrapper,
   openssl,
   libssh2,
-  mandoc,
   nim,
   pkg-config,
   brotli,
@@ -51,12 +50,10 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall =
     let
       makeWrapperArgs = ''
-        --set MANCHA_CHA $out/bin/cha \
-        --set MANCHA_MAN ${mandoc}/bin/man
+        --set MANCHA_CHA $out/bin/cha
       '';
     in
     ''
-      wrapProgram $out/bin/cha ${makeWrapperArgs}
       wrapProgram $out/bin/mancha ${makeWrapperArgs}
     '';
 
