From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.finetuning-scheduler: 2.9.0 -> 2.9.1
Date: Mon, 10 Nov 2025 23:40:49 +0000
Message-ID: <460502.patch.b99a5528c601@nixpkgs.nixlore.dev>
In-Reply-To: <460502@nixpkgs.nixlore.dev>
References: <460502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460502/commits/b99a5528c601010853e16b8899a5bc62308375a6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/speediedan/finetuning-scheduler/compare/v2.9.0...v2.9.1

Changelog: https://github.com/speediedan/finetuning-scheduler/blob/v2.9.1/CHANGELOG.md
---
 .../python-modules/finetuning-scheduler/default.nix  | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/finetuning-scheduler/default.nix b/pkgs/development/python-modules/finetuning-scheduler/default.nix
index 85b46d882a52..bf61fe277f3f 100644
--- a/pkgs/development/python-modules/finetuning-scheduler/default.nix
+++ b/pkgs/development/python-modules/finetuning-scheduler/default.nix
@@ -17,24 +17,16 @@
 
 buildPythonPackage rec {
   pname = "finetuning-scheduler";
-  version = "2.9.0";
+  version = "2.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "speediedan";
     repo = "finetuning-scheduler";
     tag = "v${version}";
-    hash = "sha256-AfkrWuqpFS71Zrh5NsamzxMitKCsqPF50F9zTDdDhRg=";
+    hash = "sha256-6v7KhY2dOc/Sbw85UO9KVDSS0+4DJ+VWrQ5Tg5E8Ddc=";
   };
 
-  # See https://github.com/speediedan/finetuning-scheduler/pull/21
-  postPatch = ''
-    substituteInPlace src/finetuning_scheduler/strategy_adapters/base.py \
-      --replace-fail \
-        "from lightning.fabric.utilities.types import ReduceLROnPlateau" \
-        "from torch.optim.lr_scheduler import ReduceLROnPlateau"
-  '';
-
   build-system = [ setuptools ];
 
   pythonRelaxDeps = [
