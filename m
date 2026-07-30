From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] collada-dom: doCheck
Date: Thu, 30 Jul 2026 15:31:57 +0000
Message-ID: <547434.patch.09e933bb5154@nixpkgs.nixlore.dev>
In-Reply-To: <547434@nixpkgs.nixlore.dev>
References: <547434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547434/commits/09e933bb5154f51ce7fb7289d202f8cbf5a570e7
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/collada-dom/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/co/collada-dom/package.nix b/pkgs/by-name/co/collada-dom/package.nix
index 8e2af01b70d2..af9b80b6875f 100644
--- a/pkgs/by-name/co/collada-dom/package.nix
+++ b/pkgs/by-name/co/collada-dom/package.nix
@@ -48,6 +48,12 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
+  cmakeFlags = [
+    (lib.cmakeBool "OPT_COMPILE_TESTS" finalAttrs.doCheck)
+  ];
+
+  doCheck = true;
+
   meta = {
     description = "API that provides a C++ object representation of a COLLADA XML instance document";
     longDescription = "This is a fork of [rdiankov/collada-dom](https://github.com/rdiankov/collada-dom) which has been unmaintained for six years.";
