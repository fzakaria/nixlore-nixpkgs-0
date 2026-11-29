From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paru: 2.2.0 -> 2.2.1
Date: Sun, 29 Nov 2026 18:18:43 +0000
Message-ID: <595161.patch.e739cb38f581@nixpkgs.nixlore.dev>
In-Reply-To: <595161@nixpkgs.nixlore.dev>
References: <595161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595161/commits/e739cb38f581da2dbb9536da25578721f3d49d2c
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paru/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paru/package.nix b/pkgs/by-name/pa/paru/package.nix
index 11389b8aea45..2f673547a8d6 100644
--- a/pkgs/by-name/pa/paru/package.nix
+++ b/pkgs/by-name/pa/paru/package.nix
@@ -8,20 +8,21 @@
   libarchive,
   openssl,
   pacman,
+  git,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "paru";
-  version = "2.2.0";
+  version = "2.2.1";
 
   src = fetchFromGitHub {
     owner = "Morganamilo";
     repo = "paru";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0V8v0Er+8Hs9HjnLsTfzkmQ7pYxw/2rMtN78MK6piMg=";
+    hash = "sha256-s8BjtJKDr331Q2q3dr8ZMloIcsnIFQukR3ibgn0E3FQ=";
   };
 
-  cargoHash = "sha256-BecGagGsapbvnYuX+arSKwgIxzVXU+CGWoy+YMyA8VU=";
+  cargoHash = "sha256-nyYZiz8iMfas83LbkYBhYHQkToL4FGUB9nbg3hyJD4A=";
 
   postPatch = ''
     substituteInPlace tests/startup.rs \
@@ -45,6 +46,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     sh ./scripts/mkmo locale/
   '';
 
+  nativeCheckInputs = [
+    git
+  ];
+
   postInstall = ''
     installManPage man/paru.8 man/paru.conf.5
     installShellCompletion --name paru.bash --bash completions/bash
