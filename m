From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/50] python3Packages.seccomp: move env vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 21:40:39 +0000
Message-ID: <492257.patch.8dfc5efa7843@nixpkgs.nixlore.dev>
In-Reply-To: <492257@nixpkgs.nixlore.dev>
References: <492257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492257/commits/8dfc5efa7843b5601ce32732e754f25f5b573b66
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/seccomp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/seccomp/default.nix b/pkgs/development/python-modules/seccomp/default.nix
index 951e4b31722a..07c6989957ca 100644
--- a/pkgs/development/python-modules/seccomp/default.nix
+++ b/pkgs/development/python-modules/seccomp/default.nix
@@ -11,7 +11,7 @@ buildPythonPackage rec {
   format = "setuptools";
   src = libseccomp.pythonsrc;
 
-  VERSION_RELEASE = version; # used by build system
+  env.VERSION_RELEASE = version; # used by build system
 
   nativeBuildInputs = [ cython ];
   buildInputs = [ libseccomp ];
