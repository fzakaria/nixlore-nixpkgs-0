From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cider-2: 3.1.8 -> 4.0.0
Date: Sat, 13 Jun 2026 08:57:24 +0000
Message-ID: <531286.patch.e447062c9714@nixpkgs.nixlore.dev>
In-Reply-To: <531286@nixpkgs.nixlore.dev>
References: <531286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531286/commits/e447062c97148abd0db655f9774ac0f0a2d21fcc
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cider-2/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ci/cider-2/package.nix b/pkgs/by-name/ci/cider-2/package.nix
index 90c81aecc8b1..c30678890e5a 100644
--- a/pkgs/by-name/ci/cider-2/package.nix
+++ b/pkgs/by-name/ci/cider-2/package.nix
@@ -18,11 +18,11 @@
 }:
 stdenv.mkDerivation rec {
   pname = "cider-2";
-  version = "3.1.8";
+  version = "4.0.0";
 
   src = fetchurl {
     url = "https://repo.cider.sh/apt/pool/main/cider-v${version}-linux-x64.deb";
-    hash = "sha256-cYtUVoDSESzElmmvhTPhLBXjiZF6fo3cJaw1QYCtVCg=";
+    hash = "sha256-Z5B7VQatTEktt4e7aF5EGDTufgwfRHJzCZ1Lia/aIFk=";
   };
 
   nativeBuildInputs = [
@@ -62,10 +62,6 @@ stdenv.mkDerivation rec {
   postInstall = ''
     ${lib.getExe asar} extract $out/lib/cider/resources/app.asar ./cider-build
 
-    # Patch login popup webview creation
-    substituteInPlace ./cider-build/.vite/build/events-*.js \
-      --replace-fail 'else if(c.includes(r))return{action:"allow"}' 'else if(c.includes(r))return{action:"allow",overrideBrowserWindowOptions:{webPreferences:{devTools:!0,nodeIntegration:!1,contextIsolation:!0,webSecurity:!1,sandbox:!1,experimentalFeatures:!0}}}'
-
     ${lib.getExe asar} pack ./cider-build $out/lib/cider/resources/app.asar
     rm -rf ./cider-build
 
