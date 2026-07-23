From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] audible-cli: 0.3.3 -> 0.4.0
Date: Thu, 23 Jul 2026 09:59:00 +0000
Message-ID: <544826.patch.ecb4cbbf2159@nixpkgs.nixlore.dev>
In-Reply-To: <544826@nixpkgs.nixlore.dev>
References: <544826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544826/commits/ecb4cbbf2159905b2a19a07d366358331bd47ccd
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audible-cli/package.nix | 49 ++++++++++++-------------
 1 file changed, 23 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/au/audible-cli/package.nix b/pkgs/by-name/au/audible-cli/package.nix
index 49ded2935e63..6a2a3955d49a 100644
--- a/pkgs/by-name/au/audible-cli/package.nix
+++ b/pkgs/by-name/au/audible-cli/package.nix
@@ -9,47 +9,44 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "audible-cli";
-  version = "0.3.3";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mkb79";
     repo = "audible-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ckI6nZUggIMvjJtN1zWXvTlVdiog0uJy6YR110A+JxM=";
+    hash = "sha256-GsPnnu7xwdcEM/Cj2jmRiDtUN3SSNmNFQrYbjXOfs0g=";
   };
 
-  nativeBuildInputs =
-    with python3Packages;
-    [
-      hatchling
-    ]
-    ++ [
-      addBinToPathHook
-      installShellFiles
-    ];
+  build-system = with python3Packages; [ hatchling ];
 
-  propagatedBuildInputs = with python3Packages; [
-    aiofiles
-    audible
-    click
-    httpx
-    packaging
-    pillow
-    questionary
-    tabulate
-    toml
-    tqdm
+  nativeBuildInputs = [
+    addBinToPathHook
+    installShellFiles
   ];
 
-  pythonRelaxDeps = [
-    "httpx"
-  ];
+  dependencies =
+    with python3Packages;
+    [
+      aiofiles
+      audible
+      click
+      httpx
+      packaging
+      pillow
+      questionary
+      tabulate
+      toml
+      tqdm
+    ]
+    ++ audible.optional-dependencies.cryptography;
 
   postInstall = ''
     installShellCompletion --cmd audible \
       --bash <(source utils/code_completion/audible-complete-bash.sh) \
-      --zsh <(source utils/code_completion/audible-complete-zsh-fish.sh)
+      --zsh <(source utils/code_completion/audible-complete-zsh.sh) \
+      --fish <(source utils/code_completion/audible-complete-fish.sh)
   '';
 
   # upstream has no tests
