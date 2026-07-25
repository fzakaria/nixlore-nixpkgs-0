From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libresidfp: 1.1.1 -> 1.1.2
Date: Sat, 25 Jul 2026 16:38:10 +0000
Message-ID: <545672.patch.990ad6d2d39b@nixpkgs.nixlore.dev>
In-Reply-To: <545672@nixpkgs.nixlore.dev>
References: <545672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545672/commits/990ad6d2d39bf9b35c19ea9224037927677e4b22
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libresidfp/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/libresidfp/package.nix b/pkgs/by-name/li/libresidfp/package.nix
index 3021326ce82c..e4d97ce8f8f2 100644
--- a/pkgs/by-name/li/libresidfp/package.nix
+++ b/pkgs/by-name/li/libresidfp/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libresidfp";
-  version = "1.1.1";
+  version = "1.1.2";
 
   src = fetchFromGitHub {
     owner = "libsidplayfp";
     repo = "libresidfp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xPIyJZWL5+tW3xk9b4dlL4klxXM6+cy38cALuhsH1zk=";
+    hash = "sha256-pczQkgx7YedPzMVUKpvLi0qtn6zs14OEe/N48OSc06c=";
   };
 
   strictDeps = true;
@@ -34,12 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
     "doc"
   ];
 
-  # https://github.com/libsidplayfp/libresidfp/pull/41
-  postPatch = ''
-    substituteInPlace configure.ac \
-      --replace-fail 'AC_SUBST([LIB_MAJOR])NEWS.md' 'AC_SUBST([LIB_MAJOR])'
-  '';
-
   nativeBuildInputs = [
     autoreconfHook
   ]
