From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tf2onnx: disable on darwin (segmentation fault)
Date: Sat, 27 Sep 2025 22:42:35 +0000
Message-ID: <446786.patch.5c8fc450822e@nixpkgs.nixlore.dev>
In-Reply-To: <446786@nixpkgs.nixlore.dev>
References: <446786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446786/commits/5c8fc450822ef43e44a30b3cf3bb7ffc15a4e69d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tf2onnx/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/tf2onnx/default.nix b/pkgs/development/python-modules/tf2onnx/default.nix
index 35ba5f495a0c..f279fa5b2c9c 100644
--- a/pkgs/development/python-modules/tf2onnx/default.nix
+++ b/pkgs/development/python-modules/tf2onnx/default.nix
@@ -65,5 +65,9 @@ buildPythonPackage rec {
     changelog = "https://github.com/onnx/tensorflow-onnx/releases/tag/v${version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ happysalada ];
+    badPlatforms = [
+      # Segmentation fault on darwin
+      lib.systems.inspect.patterns.isDarwin
+    ];
   };
 }
