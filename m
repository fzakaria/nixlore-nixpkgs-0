From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sh4d0wup: fix build with system aws-lc
Date: Tue, 17 Nov 2026 07:21:07 +0000
Message-ID: <589367.patch.7c273663cb82@nixpkgs.nixlore.dev>
In-Reply-To: <589367@nixpkgs.nixlore.dev>
References: <589367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589367/commits/7c273663cb8249b9804401584bc8a1342b1e9fbe
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/sh/sh4d0wup/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sh/sh4d0wup/package.nix b/pkgs/by-name/sh/sh4d0wup/package.nix
index 3911592bfc12..21ea153ecb7f 100644
--- a/pkgs/by-name/sh/sh4d0wup/package.nix
+++ b/pkgs/by-name/sh/sh4d0wup/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  aws-lc,
   fetchFromGitHub,
   gcc,
   go,
@@ -36,6 +37,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
   ];
   buildInputs = [
+    aws-lc
     openssl
     pcsclite
     xz
@@ -47,6 +49,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   checkInputs = [ sequoia-sq ];
+  checkFlags = [
+    # Ignored upstream, remove with the next release
+    # https://github.com/kpcyrd/sh4d0wup/commit/8c891c976de90d4bc00a264bad19262d28bd3f45
+    "--skip=sign::pgp::tests::test_sign_cleartext"
+  ];
   preCheck = ''
     export XDG_DATA_DIRS=$XDG_DATA_DIRS:${shared-mime-info}/share
   '';
