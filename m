From: "Brian Lyles" <brianmlyles@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: move rust toolchain to `nativeBuildInputs`
Date: Mon, 05 Jan 2026 02:26:26 +0000
Message-ID: <477018.patch.61f648c336af@nixpkgs.nixlore.dev>
In-Reply-To: <477018@nixpkgs.nixlore.dev>
References: <477018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477018/commits/61f648c336afdbe885e7dc0787790ae98f718308
X-GitHub-Login: zivarah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0869356f401a (git: add rust opt-in, 2025-12-31) added rustc and cargo to
`buildInputs`, but they are needed only at build time, not at run-time.
This means they belong in `nativeBuildInputs`.
---
 pkgs/by-name/gi/git/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index c4a4bd7e8334..fd9a5f2f5179 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -171,6 +171,10 @@ stdenv.mkDerivation (finalAttrs: {
     docbook_xsl
     docbook_xml_dtd_45
     libxslt
+  ]
+  ++ lib.optionals rustSupport [
+    cargo
+    rustc
   ];
   buildInputs = [
     curl
@@ -189,10 +193,6 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals withLibsecret [
     glib
     libsecret
-  ]
-  ++ lib.optionals rustSupport [
-    cargo
-    rustc
   ];
 
   # required to support pthread_cancel()
