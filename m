From: "Andrew Plaza" <github@andrewplaza.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] readline: cross-compilation fixes for iOS
Date: Tue, 21 Apr 2026 14:27:35 +0000
Message-ID: <512100.patch.1c629c8ecaa8@nixpkgs.nixlore.dev>
In-Reply-To: <512100@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100/commits/1c629c8ecaa8fdc71535c5ef5614b70f6dc0b964
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

configure rejects shared libs on *-apple-ios; build static-only.
---
 pkgs/development/libraries/readline/8.3.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/readline/8.3.nix b/pkgs/development/libraries/readline/8.3.nix
index f9d3789834ca..952824b5be1a 100644
--- a/pkgs/development/libraries/readline/8.3.nix
+++ b/pkgs/development/libraries/readline/8.3.nix
@@ -90,6 +90,12 @@ stdenv.mkDerivation (finalAttrs: {
     ];
   };
 
+  dontDisableStatic = stdenv.hostPlatform.isiOS;
+  configureFlags = lib.optionals stdenv.hostPlatform.isiOS [
+    "--enable-static"
+    "--disable-shared"
+  ];
+
   # This install error is caused by a very old libtool. We can't autoreconfHook this package,
   # so this is the best we've got!
   postInstall = lib.optionalString stdenv.hostPlatform.isOpenBSD ''
