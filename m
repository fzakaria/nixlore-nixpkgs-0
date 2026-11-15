From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.paddlepaddle: 3.3.0 -> 3.4.0
Date: Sun, 15 Nov 2026 10:21:15 +0000
Message-ID: <588537.patch.5e3a842aedb5@nixpkgs.nixlore.dev>
In-Reply-To: <588537@nixpkgs.nixlore.dev>
References: <588537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588537/commits/5e3a842aedb5d73ed743ac2d232fd0007adee56b
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/paddlepaddle/default.nix   |  5 ++--
 .../python-modules/paddlepaddle/sources.nix   | 29 ++++++-------------
 .../python-modules/paddlepaddle/update.sh     |  2 +-
 3 files changed, 13 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/paddlepaddle/default.nix b/pkgs/development/python-modules/paddlepaddle/default.nix
index f706470bff6b..195521842282 100644
--- a/pkgs/development/python-modules/paddlepaddle/default.nix
+++ b/pkgs/development/python-modules/paddlepaddle/default.nix
@@ -48,7 +48,7 @@ let
   platform = sources.${stdenv.hostPlatform.system}.platform;
 
   src = fetchurl {
-    url = "https://paddle-whl.bj.bcebos.com/stable/${
+    url = "https://paddle-whl.cdn.bcebos.com/stable/${
       if cudaSupport then cudaVersion else "cpu"
     }/${pname}/${
       lib.replaceStrings [ "-" ] [ "_" ] pname
@@ -73,8 +73,10 @@ buildPythonPackage {
 
   buildInputs = lib.optionals cudaSupport [ rdma-core ];
 
+  # the cpu aarch64 wheels spell the requirement `opt-einsum`, all others `opt_einsum`
   pythonRelaxDeps = [
     "opt_einsum"
+    "opt-einsum"
   ];
 
   pythonRemoveDeps = lib.optionals cudaSupport [
@@ -167,7 +169,6 @@ buildPythonPackage {
     ]
     ++ lib.optionals (!cudaSupport) [
       "aarch64-linux"
-      "aarch64-darwin"
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
diff --git a/pkgs/development/python-modules/paddlepaddle/sources.nix b/pkgs/development/python-modules/paddlepaddle/sources.nix
index 07c098991300..f97b23555af3 100644
--- a/pkgs/development/python-modules/paddlepaddle/sources.nix
+++ b/pkgs/development/python-modules/paddlepaddle/sources.nix
@@ -1,38 +1,27 @@
 {
-  version = "3.3.0";
+  version = "3.4.0";
   x86_64-linux = {
     platform = "linux_x86_64";
     cpu = {
-      cp312 = "sha256-PumW7ivy0rM+mGWHb7gv8Dy3uyJGzFqgAn7dapoGQOs=";
-      cp313 = "sha256-iImCdPXNXi9OuvVjHUwAkn2dWEZaCDh1wiS0D5k1zTk=";
+      cp312 = "sha256-Fm1m0uhzRD8y5fQrsIv43PCRCblOSrVPRoP7weIFP0s=";
+      cp313 = "sha256-WsGFJVAFYgVunlyrq4l6zEkLwZ7PuanONCxk9sHOJ8U=";
     };
     gpu = {
-      cu126 = {
-        cp312 = "sha256-rYlNNuvnK3j3th+HltQPlyeLowA648E4qkUW2a8GBOU=";
-        cp313 = "sha256-hb1kDryNy72pjtNaj7SJIfL3hMsx9xMIbJ67hy2JDEU=";
-      };
       cu129 = {
-        cp312 = "sha256-Ukci896/PoTmk6Za1ZzZnO5NDeN7xMgfUMJK4Jj57J0=";
-        cp313 = "sha256-pkNs7L3AEqGARs4iM7n5eReMHj+ZJj8LGHefXmmQNTM=";
+        cp312 = "sha256-K5UM/9jLiLOEhnt6zQfqFeCPPftGEtjtkiMsxDD400M=";
+        cp313 = "sha256-p4rK055cSH6xp5//s0ix2iWFbnJSviFBGoG8MmmuziY=";
       };
       cu130 = {
-        cp312 = "sha256-yD4wdgkwRm1FdvyGAPExwpomCc4M/PC2RugBpsCUWZ8=";
-        cp313 = "sha256-3zmZ4mbxhC8LL/+wT9ip43F8E0iwzHjP9tm8+hYcTBE=";
+        cp312 = "sha256-WXRhLVDaanSpWwE0/93MFdcU4GY31g3GVatY8MOt4N8=";
+        cp313 = "sha256-U1F35fO0X/e0PQj8yeGpBVJMWi2SBYzeEbUjLdJWaZQ=";
       };
     };
   };
   aarch64-linux = {
     platform = "linux_aarch64";
     cpu = {
-      cp312 = "sha256-1GeE+enBxjIc9BTulCvXBeC6HI0XRcPdf/20mb/HE3w=";
-      cp313 = "sha256-LfBVU8RHRDXAAFlfN623fOUJMWGFT5AWntKTyDaLlB4=";
-    };
-  };
-  aarch64-darwin = {
-    platform = "macosx_11_0_arm64";
-    cpu = {
-      cp312 = "sha256-F6q2uQ2M7yzPiT9L6CzwXpBuIf6GxAo0/qZwGTfXeCs=";
-      cp313 = "sha256-tWeBNUsYBj9DqH89ViraWk+KQ3/iMSqxAy+omtWlTsA=";
+      cp312 = "sha256-aTgMoRPz3L5YBAedW67uAGrPdDV67ZA1ku0FGQUU6Jw=";
+      cp313 = "sha256-5IChMV/ZmLscqfmMm0Q979e/Y29sD0AM4NoyYxYu25Y=";
     };
   };
 }
diff --git a/pkgs/development/python-modules/paddlepaddle/update.sh b/pkgs/development/python-modules/paddlepaddle/update.sh
index b436690526d3..8c53b67c11e7 100755
--- a/pkgs/development/python-modules/paddlepaddle/update.sh
+++ b/pkgs/development/python-modules/paddlepaddle/update.sh
@@ -15,7 +15,7 @@ for system in $systems; do
     done
 done
 
-for cuda in "12_6" "12_9" "13_0"; do
+for cuda in "12_9" "13_0"; do
     for pythonPackages in "python313Packages" "python312Packages"; do
         hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url $(nix eval --raw --file . pkgsCuda.cudaPackages_${cuda}.pkgs.$pythonPackages.paddlepaddle.src.url --system x86_64-linux)))
         update-source-version pkgsCuda.cudaPackages_${cuda}.pkgs.$pythonPackages.paddlepaddle $latestVersion $hash --file=pkgs/development/python-modules/paddlepaddle/sources.nix --system=x86_64-linux --ignore-same-version --ignore-same-hash
