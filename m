From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/33] libxml2: patch shebang of xml2-config
Date: Thu, 17 Sep 2026 10:09:10 +0000
Message-ID: <564161.patch.7a7555ff4f27@nixpkgs.nixlore.dev>
In-Reply-To: <564161@nixpkgs.nixlore.dev>
References: <564161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564161/commits/7a7555ff4f271068acede70d8c0ce761a28f251c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libxml2/common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/libxml2/common.nix b/pkgs/development/libraries/libxml2/common.nix
index 8fba99a49a1d..ceee6f3c5a26 100644
--- a/pkgs/development/libraries/libxml2/common.nix
+++ b/pkgs/development/libraries/libxml2/common.nix
@@ -120,6 +120,11 @@ stdenv'.mkDerivation (finalAttrs: {
     substituteInPlace python/libxml2mod.la --replace-fail "$dev/${python3.sitePackages}" "$py/${python3.sitePackages}"
   '';
 
+  preFixup = ''
+    # xml2-config will end up in $dev, so we must patch its shebangs for the build host
+    patchShebangs --build $bin/bin/xml2-config
+  '';
+
   postFixup = ''
     moveToOutput bin/xml2-config "$dev"
   ''
