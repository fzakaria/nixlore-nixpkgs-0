From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mtools: split info & man outputs
Date: Fri, 23 Jan 2026 10:39:41 +0000
Message-ID: <483028.patch.d26ab8f9a5c9@nixpkgs.nixlore.dev>
In-Reply-To: <483028@nixpkgs.nixlore.dev>
References: <483028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483028/commits/d26ab8f9a5c92f4418247224d0bd7af6488490c6
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mt/mtools/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/mt/mtools/package.nix b/pkgs/by-name/mt/mtools/package.nix
index 8cfc3dcfab0d..96d6c2ff59fc 100644
--- a/pkgs/by-name/mt/mtools/package.nix
+++ b/pkgs/by-name/mt/mtools/package.nix
@@ -19,6 +19,12 @@ stdenv.mkDerivation rec {
   # fails to find X on darwin
   configureFlags = lib.optional stdenv.hostPlatform.isDarwin "--without-x";
 
+  outputs = [
+    "out"
+    "info"
+    "man"
+  ];
+
   buildInputs = lib.optional stdenv.hostPlatform.isDarwin libiconv;
 
   enableParallelBuilding = true;
