From: "kafu-densha" <git@kafu.observer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] screen: add versionCheckHook
Date: Sun, 04 Oct 2026 23:38:41 +0000
Message-ID: <570318.patch.af21b42fe9dc@nixpkgs.nixlore.dev>
In-Reply-To: <570318@nixpkgs.nixlore.dev>
References: <570318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570318/commits/af21b42fe9dc0e02931bb985cb9a863f6db64958
X-GitHub-Login: kafu-densha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/screen/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sc/screen/package.nix b/pkgs/by-name/sc/screen/package.nix
index af056715d7d2..6ff48950e865 100644
--- a/pkgs/by-name/sc/screen/package.nix
+++ b/pkgs/by-name/sc/screen/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   autoreconfHook,
+  versionCheckHook,
   texinfo,
   ncurses,
   libxcrypt,
@@ -42,6 +43,9 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     homepage = "https://www.gnu.org/software/screen/";
     description = "Window manager that multiplexes a physical terminal";
