From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unixtools: set licenses
Date: Sat, 08 Aug 2026 21:19:33 +0000
Message-ID: <550609.patch.e0e67e5aaffa@nixpkgs.nixlore.dev>
In-Reply-To: <550609@nixpkgs.nixlore.dev>
References: <550609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550609/commits/e0e67e5aaffaf7ba89c8e71ad1ee51e74d526f8e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/unixtools.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/top-level/unixtools.nix b/pkgs/top-level/unixtools.nix
index ed0678b24dd1..46c177d97b2f 100644
--- a/pkgs/top-level/unixtools.nix
+++ b/pkgs/top-level/unixtools.nix
@@ -41,6 +41,7 @@ let
           mainProgram = cmd;
           priority = 10;
           platforms = platforms.${stdenv.hostPlatform.parsed.kernel.name} or platforms.all;
+          inherit (provider.meta) license;
         };
         inherit (provider) version pname;
         passthru = {
@@ -75,6 +76,9 @@ let
     runCommand pkgs.less.name
       {
         inherit (pkgs.less) version pname;
+        meta = {
+          inherit (pkgs.less.meta) license;
+        };
       }
       ''
         mkdir -p $out/bin
@@ -268,6 +272,9 @@ let
     pname: paths:
     buildEnv {
       inherit paths pname version;
+      meta = {
+        license = lib.licenses.AND (lib.unique (lib.map (x: x.meta.license) paths));
+      };
     };
 
   # Compatibility derivations
