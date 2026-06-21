From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cider-2: 3.1.8 -> 4.0.0
Date: Sun, 21 Jun 2026 08:45:27 +0000
Message-ID: <533859.patch.4f9ff61d9163@nixpkgs.nixlore.dev>
In-Reply-To: <533859@nixpkgs.nixlore.dev>
References: <533859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533859/commits/4f9ff61d916397f6a0664ad95e667ad9ab24dfcb
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cider-2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ci/cider-2/package.nix b/pkgs/by-name/ci/cider-2/package.nix
index 90c81aecc8b1..388d67e41f1a 100644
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
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
 
     # Patch login popup webview creation
     substituteInPlace ./cider-build/.vite/build/events-*.js \
-      --replace-fail 'else if(c.includes(r))return{action:"allow"}' 'else if(c.includes(r))return{action:"allow",overrideBrowserWindowOptions:{webPreferences:{devTools:!0,nodeIntegration:!1,contextIsolation:!0,webSecurity:!1,sandbox:!1,experimentalFeatures:!0}}}'
+      --replace-fail 'return{action:"allow",overrideBrowserWindowOptions:{autoHideMenuBar:!0}}' 'return{action:"allow",overrideBrowserWindowOptions:{autoHideMenuBar:!0,webPreferences:{devTools:!0,nodeIntegration:!1,contextIsolation:!0,webSecurity:!1,sandbox:!1,experimentalFeatures:!0}}}'
 
     ${lib.getExe asar} pack ./cider-build $out/lib/cider/resources/app.asar
     rm -rf ./cider-build
