From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] dex2jar: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:44:43 +0000
Message-ID: <600711.patch.45c043c51f9d@nixpkgs.nixlore.dev>
In-Reply-To: <600711@nixpkgs.nixlore.dev>
References: <600711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600711/commits/45c043c51f9dfa77b02614fa9200d45bb2f9cd36
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dex2jar/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/de/dex2jar/package.nix b/pkgs/by-name/de/dex2jar/package.nix
index b157135508a1..64c1cba5dd86 100644
--- a/pkgs/by-name/de/dex2jar/package.nix
+++ b/pkgs/by-name/de/dex2jar/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  bashNonInteractive,
   jre,
   makeWrapper,
   unzip,
@@ -16,11 +17,17 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-7nxF6zwdJHSmFF2NRH5lGnNqItlmS209O+WlqBfdojo=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     unzip
   ];
 
+  # Shebangs of the d2j scripts
+  buildInputs = [ bashNonInteractive ];
+
   postPatch = ''
     rm *.bat
     chmod +x *.sh
