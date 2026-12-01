From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] w3m: enable strictDeps and __structuredAttrs
Date: Tue, 01 Dec 2026 11:56:15 +0000
Message-ID: <596075.patch.d4598798ad8c@nixpkgs.nixlore.dev>
In-Reply-To: <596075@nixpkgs.nixlore.dev>
References: <596075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596075/commits/d4598798ad8c40aeac0d9ba024e793ef3fd5b734
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/w3/w3m/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/w3/w3m/package.nix b/pkgs/by-name/w3/w3m/package.nix
index 1c3ca0788070..54d2e385ab80 100644
--- a/pkgs/by-name/w3/w3m/package.nix
+++ b/pkgs/by-name/w3/w3m/package.nix
@@ -2,9 +2,11 @@
   lib,
   stdenv,
   fetchFromSourcehut,
+  bashNonInteractive,
   ncurses,
   boehmgc,
   gettext,
+  libintl,
   zlib,
   sslSupport ? true,
   openssl,
@@ -46,6 +48,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "w3m";
   version = "0.5.6";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromSourcehut {
     owner = "~rkta";
     repo = "w3m";
@@ -82,8 +87,11 @@ stdenv.mkDerivation (finalAttrs: {
     updateAutotoolsGnuConfigScriptsHook
   ];
   buildInputs = [
+    # for patchShebangs of w3mdict.cgi
+    bashNonInteractive
     ncurses
     boehmgc
+    libintl
     zlib
   ]
   ++ lib.optional sslSupport openssl
