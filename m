From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] macaulay2: fix documentation generation
Date: Tue, 17 Nov 2026 22:16:20 +0000
Message-ID: <589657.patch.8fd3d0b8d44b@nixpkgs.nixlore.dev>
In-Reply-To: <589657@nixpkgs.nixlore.dev>
References: <589657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589657/commits/8fd3d0b8d44b4d77b4351f968a78b798bb62dfc8
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macaulay2/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
index 2fac011f30e3..a6de27ed1208 100644
--- a/pkgs/by-name/ma/macaulay2/package.nix
+++ b/pkgs/by-name/ma/macaulay2/package.nix
@@ -46,6 +46,7 @@
   onetbb,
   openssl,
   R,
+  rPackages,
   rWrapper,
   pkg-config,
   python3,
@@ -181,10 +182,18 @@ stdenv.mkDerivation (finalAttrs: {
         hash = "sha256-0+ilvDh87Gmwzx0bLhT6nnadcPwgU3uB6pKhP9VqW0Q=";
       };
     in
-    lib.optionalString downloadDocs ''
-      ln -s ${docs} ../tarfiles/${docs.name}
-      make -C libraries all-in-Macaulay2-docs
-    '';
+    if downloadDocs then
+      ''
+        ln -s ${docs} ../tarfiles/${docs.name}
+        make -C libraries all-in-Macaulay2-docs
+      ''
+    else
+      ''
+        # ForeignFunctions documentation
+        export ${lib.optionalString stdenv.hostPlatform.isDarwin "DY"}LD_LIBRARY_PATH=${lib.makeLibraryPath [ mpfr ]}
+        # RInterface documentation
+        export R_LIBS_SITE=${lib.makeSearchPath "library" (with rPackages; [ MASS ])}
+      '';
 
   buildFlags = lib.optionals downloadDocs [
     "MakeDocumentation=false"
