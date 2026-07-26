From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haskellPackages.amazonka-{core,s3-encryption}: allow crypton 1.1
Date: Sun, 26 Jul 2026 10:43:18 +0000
Message-ID: <545908.patch.f8b6781bea0f@nixpkgs.nixlore.dev>
In-Reply-To: <545908@nixpkgs.nixlore.dev>
References: <545908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545908/commits/f8b6781bea0fea2b66a0b703a1905f06d72db23f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix        | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index f911e528c6a1..1d6abb54613c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3084,13 +3084,13 @@ with haskellLib;
     amazonkaSrc = pkgs.fetchFromGitHub {
       owner = "brendanhay";
       repo = "amazonka";
-      rev = "c87e5cbb67d8116c8829c9f84db4f8da92734830";
-      sha256 = "sha256-mO9kbooiReW1cdnrG9t4yjAsm/qVQKhEN8CmCiEfJgY=";
+      rev = "b562aa3f24845e34b95748daae671860017426be";
+      sha256 = "sha256-zeA69byUJv59avBMfstNuHzeG8V09o87Fp9N98aioII=";
     };
     setAmazonkaSourceRoot =
       dir: drv:
       (overrideSrc {
-        version = "2.0-unstable-2026-05-20";
+        version = "2.0-unstable-2026-06-10";
         src = amazonkaSrc + "/${dir}";
       })
         drv;
@@ -3452,7 +3452,7 @@ with haskellLib;
   in
   amazonkaServiceOverrides
   // {
-    amazonka-core = lib.pipe super.amazonka-core [
+    amazonka-core = lib.pipe (super.amazonka-core.override { memory = self.ram; }) [
       (warnAfterVersion "2.0")
       (setAmazonkaSourceRoot "lib/amazonka-core")
       (addBuildDepends [
@@ -3469,6 +3469,11 @@ with haskellLib;
       ])
       (warnAfterVersion "2.0")
     ];
+    amazonka-s3-encryption = warnAfterVersion "2.0" (
+      setAmazonkaSourceRoot "lib/services/amazonka-s3-encryption" (
+        super.amazonka-s3-encryption.override { memory = self.ram; }
+      )
+    );
     amazonka-test = warnAfterVersion "2.0" (
       setAmazonkaSourceRoot "lib/amazonka-test" (doJailbreak super.amazonka-test)
     );
