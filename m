From: "Pablo Fraile Alonso" <pablo@pablofraile.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.magika: disable imports on aarch64
Date: Fri, 17 Oct 2025 16:54:32 +0000
Message-ID: <452980.patch.efc56c715a6c@nixpkgs.nixlore.dev>
In-Reply-To: <452980@nixpkgs.nixlore.dev>
References: <452980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452980/commits/efc56c715a6c7ba9093822c78d9712243645bf55
X-GitHub-Login: Pablito2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/magika/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/magika/default.nix b/pkgs/development/python-modules/magika/default.nix
index d8de9bfa92b9..d60d1c2ed25e 100644
--- a/pkgs/development/python-modules/magika/default.nix
+++ b/pkgs/development/python-modules/magika/default.nix
@@ -37,7 +37,9 @@ buildPythonPackage rec {
     tqdm
   ];
 
-  pythonImportsCheck = [ "magika" ];
+  # Imports in the build sandbox on aarch64-linux, but the program still works at
+  # runtime. See https://github.com/microsoft/onnxruntime/issues/10038.
+  pythonImportsCheck = lib.optionals (stdenv.system != "aarch64-linux") [ "magika" ];
 
   passthru.tests.version = testers.testVersion { package = magika; };
 
@@ -48,7 +50,5 @@ buildPythonPackage rec {
     license = licenses.asl20;
     maintainers = with maintainers; [ mihaimaruseac ];
     mainProgram = "magika-python-client";
-    # Currently, disabling on AArch64 as it onnx runtime crashes on ofborg
-    broken = stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux;
   };
 }
