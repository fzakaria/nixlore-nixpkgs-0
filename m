From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ser2net: 4.6.10 -> 4.6.11
Date: Thu, 10 Dec 2026 09:50:06 +0000
Message-ID: <600260.patch.def460d2cfe1@nixpkgs.nixlore.dev>
In-Reply-To: <600260@nixpkgs.nixlore.dev>
References: <600260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600260/commits/def460d2cfe16b9e8aac47638f6ad2bfbd8dd6d1
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While doing the upgrade, add pam for authentication and switch over to
meson since the meson version has been fixed.

Changelog: https://github.com/cminyard/ser2net/releases/tag/v4.6.11
---
 pkgs/by-name/se/ser2net/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/ser2net/package.nix b/pkgs/by-name/se/ser2net/package.nix
index b372c09a9381..7d74bb65ca8e 100644
--- a/pkgs/by-name/se/ser2net/package.nix
+++ b/pkgs/by-name/se/ser2net/package.nix
@@ -5,20 +5,23 @@
   lib,
   libyaml,
   libxcrypt,
+  meson,
+  ninja,
   nix-update-script,
+  pam,
   pkg-config,
   stdenv,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ser2net";
-  version = "4.6.10";
+  version = "4.6.11";
 
   src = fetchFromGitHub {
     owner = "cminyard";
     repo = "ser2net";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-cUbrb2x2qg3n8sLiZziaFlvHe02q7OIiAUOz7WWcK90=";
+    hash = "sha256-q7uhQbmirsB5JyvxZTG3QG1J9zypNwCH+RRtrGD9M3o=";
   };
 
   passthru = {
@@ -27,13 +30,19 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
-    autoreconfHook
+    meson
+    ninja
   ];
 
   buildInputs = [
     gensio
     libyaml
     libxcrypt
+    pam
+  ];
+
+  mesonFlags = [
+    "--buildtype=release"
   ];
 
   meta = {
