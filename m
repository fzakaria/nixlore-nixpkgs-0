From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.finetuning-scheduler: fix ReduceLROnPlateau import
Date: Wed, 05 Nov 2025 21:31:26 +0000
Message-ID: <458948.patch.2c42578129d6@nixpkgs.nixlore.dev>
In-Reply-To: <458948@nixpkgs.nixlore.dev>
References: <458948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458948/commits/2c42578129d67a6a2319986ea1c8bf0f7b39bdfb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/speediedan/finetuning-scheduler/pull/21
---
 .../python-modules/finetuning-scheduler/default.nix       | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/finetuning-scheduler/default.nix b/pkgs/development/python-modules/finetuning-scheduler/default.nix
index 113e77b2dca2..85b46d882a52 100644
--- a/pkgs/development/python-modules/finetuning-scheduler/default.nix
+++ b/pkgs/development/python-modules/finetuning-scheduler/default.nix
@@ -27,6 +27,14 @@ buildPythonPackage rec {
     hash = "sha256-AfkrWuqpFS71Zrh5NsamzxMitKCsqPF50F9zTDdDhRg=";
   };
 
+  # See https://github.com/speediedan/finetuning-scheduler/pull/21
+  postPatch = ''
+    substituteInPlace src/finetuning_scheduler/strategy_adapters/base.py \
+      --replace-fail \
+        "from lightning.fabric.utilities.types import ReduceLROnPlateau" \
+        "from torch.optim.lr_scheduler import ReduceLROnPlateau"
+  '';
+
   build-system = [ setuptools ];
 
   pythonRelaxDeps = [
