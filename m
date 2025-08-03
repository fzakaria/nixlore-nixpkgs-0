From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/3]_libnick:_2025.6.1_=E2=86=92_2025.8.0?=
Date: Sun, 03 Aug 2025 19:46:23 +0000
Message-ID: <430728.patch.a3cdfe961dfd@nixpkgs.nixlore.dev>
In-Reply-To: <430728@nixpkgs.nixlore.dev>
References: <430728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430728/commits/a3cdfe961dfd59803797b92278a6be7017a03710
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnick/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libnick/package.nix b/pkgs/by-name/li/libnick/package.nix
index e3830e273ad6..c5307902ff76 100644
--- a/pkgs/by-name/li/libnick/package.nix
+++ b/pkgs/by-name/li/libnick/package.nix
@@ -9,6 +9,7 @@
   openssl,
   sqlcipher,
   boost,
+  cpr,
   curl,
   glib,
   libsecret,
@@ -19,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libnick";
-  version = "2025.6.1";
+  version = "2025.8.0";
 
   src = fetchFromGitHub {
     owner = "NickvisionApps";
     repo = "libnick";
     tag = finalAttrs.version;
-    hash = "sha256-Ir2Jke1zK4pKldQJHaT0Ju0ubz7H6nx16hDNl6u48Ck=";
+    hash = "sha256-LgvU5a3W5Oii6pRAAKZo28yOyPRUMjxwEXDZ2jXJPGM=";
   };
 
   nativeBuildInputs = [
@@ -39,17 +40,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     boost
-    libmaddy-markdown
   ]
   ++ lib.optionals stdenv.hostPlatform.isUnix [
     glib
     openssl
-  ]
-  ++ lib.optional stdenv.hostPlatform.isWindows sqlcipher;
+  ];
 
   propagatedBuildInputs = [
     curl
+    cpr
     libsecret
+    libmaddy-markdown
+    sqlcipher
   ];
 
   cmakeFlags = [
