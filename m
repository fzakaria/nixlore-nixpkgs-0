From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.draccus: fix build with python 3.14
Date: Sat, 16 May 2026 14:40:43 +0000
Message-ID: <520954.patch.5d8782b399b0@nixpkgs.nixlore.dev>
In-Reply-To: <520954@nixpkgs.nixlore.dev>
References: <520954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520954/commits/5d8782b399b065d3989d583ca3743e7e41902cf8
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/draccus/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/draccus/default.nix b/pkgs/development/python-modules/draccus/default.nix
index 02f3a89fa5a3..99bbcbd2c36c 100644
--- a/pkgs/development/python-modules/draccus/default.nix
+++ b/pkgs/development/python-modules/draccus/default.nix
@@ -39,6 +39,13 @@ buildPythonPackage rec {
     })
   ];
 
+  # Pass non-callable type= (typing.Union, X | Y) through argparse.
+  postPatch = ''
+    substituteInPlace draccus/wrappers/field_wrapper.py \
+      --replace-fail '_arg_options["type"] = tpe' \
+                     '_arg_options["type"] = tpe if callable(tpe) else str'
+  '';
+
   build-system = [
     setuptools
   ];
