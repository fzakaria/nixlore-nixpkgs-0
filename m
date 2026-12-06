From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] freetds: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:12:58 +0000
Message-ID: <598343.patch.5cc87ccf11d3@nixpkgs.nixlore.dev>
In-Reply-To: <598343@nixpkgs.nixlore.dev>
References: <598343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598343/commits/5cc87ccf11d3e134d83d4e5e5fc53a145f749b6b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freetds/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/freetds/package.nix b/pkgs/by-name/fr/freetds/package.nix
index cdefc7c8b115..c78b27362194 100644
--- a/pkgs/by-name/fr/freetds/package.nix
+++ b/pkgs/by-name/fr/freetds/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   autoreconfHook,
+  bashNonInteractive,
   pkg-config,
   openssl,
   odbcSupport ? true,
@@ -29,7 +30,12 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     openssl
   ]
-  ++ lib.optional odbcSupport unixodbc;
+  ++ lib.optional odbcSupport unixodbc
+  # Shebang of osql
+  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) bashNonInteractive;
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   nativeBuildInputs = [
     autoreconfHook
