From: "kafu-densha" <git@kafu.observer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] screen: add versionCheckHook
Date: Mon, 05 Oct 2026 00:08:55 +0000
Message-ID: <570325.patch.257a3d9a11d4@nixpkgs.nixlore.dev>
In-Reply-To: <570325@nixpkgs.nixlore.dev>
References: <570325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570325/commits/257a3d9a11d45fcf2740412ff2615e6b0e2057fb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit af21b42fe9dc0e02931bb985cb9a863f6db64958)
---
 pkgs/by-name/sc/screen/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sc/screen/package.nix b/pkgs/by-name/sc/screen/package.nix
index 2717db28c943..3be0a4468536 100644
--- a/pkgs/by-name/sc/screen/package.nix
+++ b/pkgs/by-name/sc/screen/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   fetchpatch,
   autoreconfHook,
+  versionCheckHook,
   texinfo,
   ncurses,
   libxcrypt,
@@ -70,6 +71,9 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     homepage = "https://www.gnu.org/software/screen/";
     description = "Window manager that multiplexes a physical terminal";
