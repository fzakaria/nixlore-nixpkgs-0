From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemtap-unwrapped: enable __structuredAttrs, strictDeps
Date: Fri, 17 Jul 2026 13:10:54 +0000
Message-ID: <542942.patch.781c3e5b3288@nixpkgs.nixlore.dev>
In-Reply-To: <542942@nixpkgs.nixlore.dev>
References: <542942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542942/commits/781c3e5b32880fe0c40fc3c8772ce4c32dd8e81f
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/systemtap-unwrapped/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sy/systemtap-unwrapped/package.nix b/pkgs/by-name/sy/systemtap-unwrapped/package.nix
index afad124fb852..5abcf9b6d235 100644
--- a/pkgs/by-name/sy/systemtap-unwrapped/package.nix
+++ b/pkgs/by-name/sy/systemtap-unwrapped/package.nix
@@ -8,12 +8,16 @@
   cpio,
   elfutils,
   python3,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "systemtap";
   version = "5.4";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchgit {
     url = "git://sourceware.org/git/systemtap.git";
     rev = "release-${finalAttrs.version}";
@@ -30,14 +34,15 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     cpio
+    gettext
     python3
     python3.pkgs.setuptools
   ];
   buildInputs = [
     boost
     elfutils
-    gettext
     python3
+    bashNonInteractive
   ];
   enableParallelBuilding = true;
 
