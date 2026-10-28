From: "Emilia" <emilia@emilia.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] finalmouse-udev-rules: add udevCheckHook
Date: Wed, 28 Oct 2026 21:32:12 +0000
Message-ID: <580241.patch.fb3859cb41aa@nixpkgs.nixlore.dev>
In-Reply-To: <580241@nixpkgs.nixlore.dev>
References: <580241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580241/commits/fb3859cb41aa3690e4f80d84b6314364652b2d85
X-GitHub-Login: Emiliaaah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/finalmouse-udev-rules/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fi/finalmouse-udev-rules/package.nix b/pkgs/by-name/fi/finalmouse-udev-rules/package.nix
index 2b6eba9f5d26..ae9a1b712f92 100644
--- a/pkgs/by-name/fi/finalmouse-udev-rules/package.nix
+++ b/pkgs/by-name/fi/finalmouse-udev-rules/package.nix
@@ -2,6 +2,8 @@
   fetchFromGitHub,
   lib,
   stdenv,
+  udevCheckHook,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation {
@@ -15,6 +17,9 @@ stdenv.mkDerivation {
     hash = "sha256-oDufIqFVW2rRRB8oWc36BZMYkeZvW5phJsbL9Ai7JaU=";
   };
 
+  nativeBuildInputs = [ udevCheckHook ];
+  doInstallCheck = true;
+
   dontUnpack = true;
 
   installPhase = ''
