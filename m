From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redstore: use configureFlags instead of configureFlagsArray
Date: Wed, 18 Nov 2026 22:55:35 +0000
Message-ID: <590139.patch.4455e9868263@nixpkgs.nixlore.dev>
In-Reply-To: <590139@nixpkgs.nixlore.dev>
References: <590139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590139/commits/4455e9868263313f1e412ac7eec260d418a0a4ea
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With __structuredAttrs we can now handle spaces correctly.
---
 pkgs/by-name/re/redstore/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/re/redstore/package.nix b/pkgs/by-name/re/redstore/package.nix
index c4acda5f493b..9c13bdb08988 100644
--- a/pkgs/by-name/re/redstore/package.nix
+++ b/pkgs/by-name/re/redstore/package.nix
@@ -39,12 +39,10 @@ stdenv.mkDerivation (finalAttrs: {
     librdf_rasqal
   ];
 
-  preConfigure = ''
+  configureFlags = [
     # Define _XOPEN_SOURCE to enable, e.g., getaddrinfo.
-    configureFlagsArray+=(
-      "CFLAGS=-D_XOPEN_SOURCE=600 -I${librdf_raptor2}/include/raptor2 -I${librdf_rasqal}/include/rasqal"
-    )
-  '';
+    "CFLAGS=-D_XOPEN_SOURCE=600 -I${librdf_raptor2}/include/raptor2 -I${librdf_rasqal}/include/rasqal"
+  ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
