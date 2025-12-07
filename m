From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.magika: remove broken condition for aarch64-linux
Date: Sun, 07 Dec 2025 03:03:04 +0000
Message-ID: <468596.patch.e2f5eabbb568@nixpkgs.nixlore.dev>
In-Reply-To: <468596@nixpkgs.nixlore.dev>
References: <468596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468596/commits/e2f5eabbb568db946e6e241ba43558506f544331
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/magika/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/magika/default.nix b/pkgs/development/python-modules/magika/default.nix
index 769b9ceaa20c..0b048afb80a6 100644
--- a/pkgs/development/python-modules/magika/default.nix
+++ b/pkgs/development/python-modules/magika/default.nix
@@ -9,7 +9,6 @@
   hatchling,
   python-dotenv,
   pythonOlder,
-  stdenv,
   tabulate,
   testers,
   tqdm,
@@ -48,7 +47,5 @@ buildPythonPackage rec {
     license = licenses.asl20;
     maintainers = with maintainers; [ mihaimaruseac ];
     mainProgram = "magika-python-client";
-    # Currently, disabling on AArch64 as it onnx runtime crashes on ofborg
-    broken = stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux;
   };
 }
