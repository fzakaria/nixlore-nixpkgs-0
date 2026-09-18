From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libxml2: patch shebang of xml2-config
Date: Fri, 18 Sep 2026 12:30:22 +0000
Message-ID: <564572.patch.79d06843a6e0@nixpkgs.nixlore.dev>
In-Reply-To: <564572@nixpkgs.nixlore.dev>
References: <564572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564572/commits/79d06843a6e0bed3b3993c0e084e1805b2016525
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libxml2/common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/libxml2/common.nix b/pkgs/development/libraries/libxml2/common.nix
index 6fbae9218df3..ff34192cfb6b 100644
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
     moveToOutput lib/xml2Conf.sh "$dev"
