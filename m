From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chicago95: fix `noBrokenSymlinks`
Date: Mon, 10 Nov 2025 00:03:10 +0000
Message-ID: <460199.patch.9a86a3568f46@nixpkgs.nixlore.dev>
In-Reply-To: <460199@nixpkgs.nixlore.dev>
References: <460199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460199/commits/9a86a3568f4653758c8aeff29852a60248901bba
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chicago95/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ch/chicago95/package.nix b/pkgs/by-name/ch/chicago95/package.nix
index d3a9e61289a7..1901362a646c 100644
--- a/pkgs/by-name/ch/chicago95/package.nix
+++ b/pkgs/by-name/ch/chicago95/package.nix
@@ -18,6 +18,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ gtk3 ];
 
+  buildPhase = ''
+    runHook preBuild
+    find . -xtype l -delete
+    runHook postBuild
+  '';
+
   installPhase = ''
     runHook preInstall
 
