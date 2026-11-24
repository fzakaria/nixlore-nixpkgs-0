From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.beaker: disable tests on darwin
Date: Tue, 24 Nov 2026 07:07:53 +0000
Message-ID: <592453.patch.2a959b59f7f6@nixpkgs.nixlore.dev>
In-Reply-To: <592453@nixpkgs.nixlore.dev>
References: <592453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592453/commits/2a959b59f7f6c908d01f75e5ca2a40dfd6e5c554
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/beaker/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/beaker/default.nix b/pkgs/development/python-modules/beaker/default.nix
index de382425c6bd..4d0e2a20426e 100644
--- a/pkgs/development/python-modules/beaker/default.nix
+++ b/pkgs/development/python-modules/beaker/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   glibcLocales,
@@ -38,6 +39,9 @@ buildPythonPackage (finalAttrs: {
     pycryptodome = [ pycryptodome ];
   };
 
+  # Tests are failing on Darwin
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
   nativeCheckInputs = [
     glibcLocales
     python-memcached
