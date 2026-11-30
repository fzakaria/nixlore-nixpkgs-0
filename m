From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mandoc: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 07:31:35 +0000
Message-ID: <595440.patch.d66a12bf3b77@nixpkgs.nixlore.dev>
In-Reply-To: <595440@nixpkgs.nixlore.dev>
References: <595440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595440/commits/d66a12bf3b77361a988bffa711283bb5d979bcff
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ma/mandoc/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mandoc/package.nix b/pkgs/by-name/ma/mandoc/package.nix
index 22d603e8ef20..53dc83856314 100644
--- a/pkgs/by-name/ma/mandoc/package.nix
+++ b/pkgs/by-name/ma/mandoc/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://mandoc.bsd.lv/snapshots/mandoc-${finalAttrs.version}.tar.gz";
-    sha256 = "8bf0d570f01e70a6e124884088870cbed7537f36328d512909eb10cd53179d9c";
+    hash = "sha256-i/DVcPAecKbhJIhAiIcMvtdTfzYyjVEpCesQzVMXnZw=";
   };
 
   buildInputs = [ zlib ];
@@ -57,6 +57,9 @@ stdenv.mkDerivation (finalAttrs: {
   nativeCheckInputs = [ perl ];
   preCheck = "patchShebangs --build regress/regress.pl";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   passthru.tests = {
     nixos = nixosTests.man;
   };
