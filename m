From: "Sinofine Lotusie" <i@sinofine.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmtp: 1.1.22 -> 1.1.23
Date: Thu, 03 Sep 2026 08:32:06 +0000
Message-ID: <559432.patch.8dd3fa390d38@nixpkgs.nixlore.dev>
In-Reply-To: <559432@nixpkgs.nixlore.dev>
References: <559432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559432/commits/8dd3fa390d380325e413decb712f4826c4987b8e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ca218862cbdc67091a490a845bf0d15c7f54c5f7)
---
 pkgs/by-name/li/libmtp/package.nix | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/li/libmtp/package.nix b/pkgs/by-name/li/libmtp/package.nix
index 41848990378f..902f019c70c5 100644
--- a/pkgs/by-name/li/libmtp/package.nix
+++ b/pkgs/by-name/li/libmtp/package.nix
@@ -3,7 +3,6 @@
   autoconf,
   automake,
   fetchFromGitHub,
-  fetchpatch,
   gettext,
   lib,
   libiconv,
@@ -15,29 +14,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libmtp";
-  version = "1.1.22";
+  version = "1.1.23";
 
   src = fetchFromGitHub {
     owner = "libmtp";
     repo = "libmtp";
     rev = "libmtp-${builtins.replaceStrings [ "." ] [ "-" ] finalAttrs.version}";
-    sha256 = "sha256-hIH6W8qQ6DB4ST7SlFz6CCnLsEGOWgmUb9HoHMNA3wY=";
+    sha256 = "sha256-FlPj9PEeOAWabU11dFTzDgY9TBbgmJclbeL0iULYw6A=";
   };
 
-  patches = [
-    # gettext-0.25 support
-    (fetchpatch {
-      name = "gettext-0.25.patch";
-      url = "https://github.com/libmtp/libmtp/commit/5e53ee68e61cc6547476b942b6aa9776da5d4eda.patch";
-      hash = "sha256-eXDNDHg8K+ZiO9n4RqQPJrh4V9GNiK/ZxZOA/oIX83M=";
-    })
-    (fetchpatch {
-      name = "gettext-0.25-p2.patch";
-      url = "https://github.com/libmtp/libmtp/commit/122eb9d78b370955b9c4d7618b12a2429f01b81a.patch";
-      hash = "sha256-Skqr6REBl/Egf9tS5q8k5qmEhFY+rG2fymbiu9e4Mho=";
-    })
-  ];
-
   outputs = [
     "bin"
     "dev"
