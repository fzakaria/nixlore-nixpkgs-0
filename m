From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] adoptopenjdk-icedtea-web: enable strictDeps
Date: Mon, 23 Nov 2026 21:25:20 +0000
Message-ID: <592270.patch.f643c37a7634@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/f643c37a76340af79f22d6e4635c4a42d2568999
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adoptopenjdk-icedtea-web/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ad/adoptopenjdk-icedtea-web/package.nix b/pkgs/by-name/ad/adoptopenjdk-icedtea-web/package.nix
index f07203ee701a..1e7f319a201c 100644
--- a/pkgs/by-name/ad/adoptopenjdk-icedtea-web/package.nix
+++ b/pkgs/by-name/ad/adoptopenjdk-icedtea-web/package.nix
@@ -35,19 +35,20 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     bc
     makeWrapper
-  ];
-  buildInputs = [
     cargo
     rustc
+    zip
+  ];
+  buildInputs = [
     glib
     firefox-unwrapped
-    zip
     npapi_sdk
   ];
 
   preConfigure = ''
     configureFlagsArray+=("BIN_BASH=${bash}/bin/bash")
   '';
+  strictDeps = true;
 
   patches = [ ./patches/0001-make-cargo-work-with-nix-build-on-linux.patch ];
 
