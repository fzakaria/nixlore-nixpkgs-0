From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.tensorflow-datasets: mark darwin as bad platform
Date: Fri, 04 Dec 2026 15:07:25 +0000
Message-ID: <597535.patch.291d48b47578@nixpkgs.nixlore.dev>
In-Reply-To: <597535@nixpkgs.nixlore.dev>
References: <597535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597535/commits/291d48b47578ce2ac2dfe43866305ec2b4c0381b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/tensorflow-datasets/default.nix            | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/tensorflow-datasets/default.nix b/pkgs/development/python-modules/tensorflow-datasets/default.nix
index 26080a762b8f..171017908084 100644
--- a/pkgs/development/python-modules/tensorflow-datasets/default.nix
+++ b/pkgs/development/python-modules/tensorflow-datasets/default.nix
@@ -225,5 +225,9 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/tensorflow/datasets/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ ndl ];
+    badPlatforms = [
+      # Importing tensorflow segfaults (in `preload_check`) once other native extensions are loaded
+      lib.systems.inspect.patterns.isDarwin
+    ];
   };
 })
