From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] dcw-gmt: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:38:37 +0000
Message-ID: <600706.patch.c12a18ab3bc2@nixpkgs.nixlore.dev>
In-Reply-To: <600706@nixpkgs.nixlore.dev>
References: <600706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600706/commits/c12a18ab3bc2889c36a927ce96ad56df1feed5f8
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dc/dcw-gmt/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/dc/dcw-gmt/package.nix b/pkgs/by-name/dc/dcw-gmt/package.nix
index f04e9aee2843..e5e56d8805c5 100644
--- a/pkgs/by-name/dc/dcw-gmt/package.nix
+++ b/pkgs/by-name/dc/dcw-gmt/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   fetchFromGitHub,
 }:
 
@@ -15,6 +16,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-OgFonNbhvzRfQZksnwIbgASbMGnL0bmD4wkXZBl3kIU=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebangs of the helper scripts
+  buildInputs = lib.optional (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) bashNonInteractive;
+
   installPhase = ''
     mkdir -p $out/share/dcw-gmt
     cp -rv ./* $out/share/dcw-gmt
