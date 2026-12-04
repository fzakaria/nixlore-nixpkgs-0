From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] talloc: enable strictDeps and structuredAttrs
Date: Fri, 04 Dec 2026 08:16:01 +0000
Message-ID: <597405.patch.8e4cbb5dc14f@nixpkgs.nixlore.dev>
In-Reply-To: <597405@nixpkgs.nixlore.dev>
References: <597405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597405/commits/8e4cbb5dc14faa8b7ca0c5a93939ebbe70355f6e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/talloc/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/talloc/package.nix b/pkgs/by-name/ta/talloc/package.nix
index fe340fe53425..18ef965c996f 100644
--- a/pkgs/by-name/ta/talloc/package.nix
+++ b/pkgs/by-name/ta/talloc/package.nix
@@ -23,10 +23,14 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-kSr6I3UQrlQqdzOZjrGKErzaNatnKcji3bQ+jQ66sAc=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     python3
     wafHook
+    libxslt
     docbook-xsl-nons
     docbook_xml_dtd_42
   ]
@@ -37,7 +41,6 @@ stdenv.mkDerivation rec {
   buildInputs = [
     python3
     readline
-    libxslt
     libxcrypt
   ];
 
