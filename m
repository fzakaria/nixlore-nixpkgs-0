From: "Brett Eisenberg" <brett@librum.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nmtrust: 0.1.1 -> 0.2.0
Date: Wed, 12 Aug 2026 05:23:45 +0000
Message-ID: <551739.patch.3cb07e7cd2d9@nixpkgs.nixlore.dev>
In-Reply-To: <551739@nixpkgs.nixlore.dev>
References: <551739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551739/commits/3cb07e7cd2d9e2d6e0f4c4e56e05109605389443
X-GitHub-Login: brett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/brett/nmtrust-nix/releases/tag/v0.2.0

Trust evaluation now ignores loopback, and trust targets are started
without blocking on the units they pull in.

Assisted-by: Claude Code (Claude Opus 5)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/nm/nmtrust/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/nm/nmtrust/package.nix b/pkgs/by-name/nm/nmtrust/package.nix
index a36a40c8c6f0..2ce131458fbe 100644
--- a/pkgs/by-name/nm/nmtrust/package.nix
+++ b/pkgs/by-name/nm/nmtrust/package.nix
@@ -12,9 +12,9 @@
   util-linux,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "nmtrust";
-  version = "0.1.1";
+  version = "0.2.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -22,8 +22,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "brett";
     repo = "nmtrust-nix";
-    rev = "v0.1.1";
-    hash = "sha256-niCbYxeunNxfkM/HEUiMAvwiholR0nmEPqssOOl9Qvo=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-vn1Kwy8vrXyOqj4kfiYHXH3VgMwP8jIDXSP0jAbNWRU=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -70,4 +70,4 @@ stdenv.mkDerivation {
     mainProgram = "nmtrust";
     platforms = lib.platforms.linux;
   };
-}
+})
