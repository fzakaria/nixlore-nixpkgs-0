From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] log4shib: fix meta and split outputs
Date: Fri, 25 Sep 2026 12:53:31 +0000
Message-ID: <566838.patch.a78c0fedc7da@nixpkgs.nixlore.dev>
In-Reply-To: <566838@nixpkgs.nixlore.dev>
References: <566838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566838/commits/a78c0fedc7dabc6789f150ae294538afb6d9bf15
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/log4shib/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/log4shib/package.nix b/pkgs/by-name/lo/log4shib/package.nix
index c4d53de8eb0b..f1556a96fd78 100644
--- a/pkgs/by-name/lo/log4shib/package.nix
+++ b/pkgs/by-name/lo/log4shib/package.nix
@@ -10,6 +10,11 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "log4shib";
   version = "2.0.1";
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   src = fetchFromCodeberg {
     owner = "Shibboleth";
     repo = "cpp-log4shib";
@@ -25,6 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Forked version of log4cpp that has been created for the Shibboleth project";
     maintainers = with lib.maintainers; [ drawbu ];
     license = lib.licenses.lgpl21;
-    homepage = "http://log4cpp.sf.net";
+    homepage = "https://codeberg.org/Shibboleth/cpp-log4shib";
   };
 })
