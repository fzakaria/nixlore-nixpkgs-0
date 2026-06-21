From: "TANIGUCHI Kohei" <a.d.xvii.kal.mai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] terminal-notifier: drop redundant apple-sdk
Date: Sun, 21 Jun 2026 10:41:23 +0000
Message-ID: <533878.patch.ca61bbb69311@nixpkgs.nixlore.dev>
In-Reply-To: <533878@nixpkgs.nixlore.dev>
References: <533878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533878/commits/ca61bbb69311a85c35e272d65618a450ce69542c
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default SDK is included in the Darwin stdenv, so packages that use
the default do not need to list `apple-sdk` explicitly
(https://nixos.org/manual/nixpkgs/unstable/#sec-darwin).

Assisted-by: Claude Opus 4.8 (claude-opus-4-8)
---
 pkgs/by-name/te/terminal-notifier/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/te/terminal-notifier/package.nix b/pkgs/by-name/te/terminal-notifier/package.nix
index c5c0cfc34d84..c0d0927170c2 100644
--- a/pkgs/by-name/te/terminal-notifier/package.nix
+++ b/pkgs/by-name/te/terminal-notifier/package.nix
@@ -1,5 +1,4 @@
 {
-  apple-sdk,
   fetchFromGitHub,
   ibtool,
   lib,
@@ -32,10 +31,6 @@ stdenv.mkDerivation (finalAttrs: {
     llvmPackages.lld
   ];
 
-  buildInputs = [
-    apple-sdk
-  ];
-
   xcbuildFlags = [
     "-target"
     "terminal-notifier"
