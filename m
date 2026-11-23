From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] aba: enable structuredAttrs
Date: Mon, 23 Nov 2026 21:25:18 +0000
Message-ID: <592270.patch.384ab37e7955@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/384ab37e7955ec967bbb2330485e7cc27addc1c6
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now we can handle whitespace in justFlags directly.
---
 pkgs/by-name/ab/aba/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ab/aba/package.nix b/pkgs/by-name/ab/aba/package.nix
index 075de6a1cd24..4d398ecd7d07 100644
--- a/pkgs/by-name/ab/aba/package.nix
+++ b/pkgs/by-name/ab/aba/package.nix
@@ -33,13 +33,11 @@ rustPlatform.buildRustPackage {
     sed -i '/strip[[:space:]]*=[[:space:]]*true/s/true/false/' ./Cargo.toml
   '';
 
-  preBuild = ''
-    justFlagsArray+=(
-      PREFIX=${placeholder "out"}
-      MANIFEST_OPTS="--frozen --locked --profile=release"
-      INSTALL_OPTS="--no-track"
-    )
-  '';
+  justFlags = [
+    "PREFIX=${placeholder "out"}"
+    "MANIFEST_OPTS=--frozen --locked --profile=release"
+    "INSTALL_OPTS=--no-track"
+  ];
 
   # There are no tests
   doCheck = false;
@@ -47,6 +45,8 @@ rustPlatform.buildRustPackage {
 
   passthru.updateScript = nix-update-script { };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Address book for aerc";
     homepage = "https://sr.ht/~onemoresuza/aba/";
