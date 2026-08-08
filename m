From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qdng: 1.0.0 -> 1.0.1
Date: Sat, 08 Aug 2026 11:09:51 +0000
Message-ID: <550457.patch.75c6a71dc843@nixpkgs.nixlore.dev>
In-Reply-To: <550457@nixpkgs.nixlore.dev>
References: <550457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550457/commits/75c6a71dc843e74a7052d7ac339cb8d0e5134cde
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qd/qdng/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qd/qdng/package.nix b/pkgs/by-name/qd/qdng/package.nix
index d2267a71e623..70a4ea61aa61 100644
--- a/pkgs/by-name/qd/qdng/package.nix
+++ b/pkgs/by-name/qd/qdng/package.nix
@@ -17,15 +17,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qdng";
-  version = "1.0.0";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "quantum-dynamics-ng";
     repo = "QDng";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-T59Bb014KSUOOFTFjPOrWmbF6GqIqAIyrb3Xe5TwU88=";
+    hash = "sha256-SK1sutYXlhgZffl/bJb/iRTGOVNYcnnfsSQPbiS3b50=";
   };
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   configureFlags = [
     "--enable-openmp"
     "--disable-gccopt"
@@ -33,6 +38,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  # Remove static library leftovers
+  postInstall = ''
+    rm -r $out/lib
+  '';
+
   nativeBuildInputs = [
     autoreconfHook
     bison
