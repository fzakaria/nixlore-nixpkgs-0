From: "Mateusz Kubica" <mateusz.kubica@wavephotonics.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.nlopt: respect current python interpreter
Date: Sat, 04 Oct 2025 00:03:35 +0000
Message-ID: <448382.patch.74ac950104fc@nixpkgs.nixlore.dev>
In-Reply-To: <448382@nixpkgs.nixlore.dev>
References: <448382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448382/commits/74ac950104fc037dc951b72d921d620cf046217f
X-GitHub-Login: sheevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nlopt/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nlopt/default.nix b/pkgs/development/python-modules/nlopt/default.nix
index 55bfc2d2884c..b64d7992560c 100644
--- a/pkgs/development/python-modules/nlopt/default.nix
+++ b/pkgs/development/python-modules/nlopt/default.nix
@@ -1,5 +1,12 @@
 {
   toPythonModule,
   pkgs,
+  python,
 }:
-toPythonModule (pkgs.nlopt.override { withPython = true; })
+toPythonModule (
+  pkgs.nlopt.override {
+    withPython = true;
+    python3 = python;
+    python3Packages = python.pkgs;
+  }
+)
