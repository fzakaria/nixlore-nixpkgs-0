From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] Revert "python3Packages.pytorch-tokenizers: disable on Darwin due to broken sentencepiece"
Date: Sun, 14 Dec 2025 02:07:16 +0000
Message-ID: <470582.patch.e2bd70be210a@nixpkgs.nixlore.dev>
In-Reply-To: <470582@nixpkgs.nixlore.dev>
References: <470582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470582/commits/e2bd70be210a45fd8cbe2b6077be43b02a4e5ae6
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 210e2b9572b48ef517ce29d96d39b760f85fe53e.
---
 .../python-modules/pytorch-tokenizers/default.nix            | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/pytorch-tokenizers/default.nix b/pkgs/development/python-modules/pytorch-tokenizers/default.nix
index c8d04e185462..e87b613b887a 100644
--- a/pkgs/development/python-modules/pytorch-tokenizers/default.nix
+++ b/pkgs/development/python-modules/pytorch-tokenizers/default.nix
@@ -90,10 +90,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/meta-pytorch/tokenizers";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ GaetanLepage ];
-    badPlatforms = [
-      # sentencepiece 0.21.0 segfaults when initialized on Darwin
-      # See https://github.com/NixOS/nixpkgs/issues/466092
-      lib.systems.inspect.patterns.isDarwin
-    ];
   };
 }
