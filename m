From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mkProtonBinDerivation: enable __structuredAttrs and strictDeps
Date: Sat, 14 Nov 2026 14:16:08 +0000
Message-ID: <588189.patch.bc6774c24489@nixpkgs.nixlore.dev>
In-Reply-To: <588189@nixpkgs.nixlore.dev>
References: <588189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588189/commits/bc6774c2448968395eeb1ca6e7cff72529fa239e
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/proton/mk-proton-bin-derivation.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/proton/mk-proton-bin-derivation.nix b/pkgs/build-support/proton/mk-proton-bin-derivation.nix
index 31bebabebdec..a316534b02e1 100644
--- a/pkgs/build-support/proton/mk-proton-bin-derivation.nix
+++ b/pkgs/build-support/proton/mk-proton-bin-derivation.nix
@@ -38,6 +38,9 @@ lib.extendMkDerivation {
     in
     assert lib.all checkVariant (lib.attrNames variants);
     {
+      __structuredAttrs = true;
+      strictDeps = true;
+
       inherit steamDisplayName;
 
       inherit (variants.${stdenvNoCC.hostPlatform.system}) src toolName;
