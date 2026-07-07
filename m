From: "Ruud van Asseldonk" <dev@ruuda.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nsd: remove references to -dev store paths
Date: Tue, 07 Jul 2026 13:30:13 +0000
Message-ID: <539271.patch.2466716834b6@nixpkgs.nixlore.dev>
In-Reply-To: <539271@nixpkgs.nixlore.dev>
References: <539271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539271/commits/2466716834b6f40cf88bc8795e5236a112836622
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This drops 4 paths from the closure, which saves about 3.7 MiB in nsd's
closure size.
---
 pkgs/by-name/ns/nsd/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ns/nsd/package.nix b/pkgs/by-name/ns/nsd/package.nix
index 002df58a2a85..a49d4809dbfb 100644
--- a/pkgs/by-name/ns/nsd/package.nix
+++ b/pkgs/by-name/ns/nsd/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  removeReferencesTo,
   fstrm,
   libevent,
   openssl,
@@ -51,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
+    removeReferencesTo
   ]
   ++ lib.optionals withDnstap [ protobuf ];
 
@@ -96,6 +98,10 @@ stdenv.mkDerivation (finalAttrs: {
       "--with-configdir=etc/nsd"
     ];
 
+  postFixup = ''
+    find "$out" -type f -exec remove-references-to -t ${openssl.dev} -t ${libevent.dev} '{}' +
+  '';
+
   passthru.tests = {
     inherit (nixosTests) nsd;
   };
