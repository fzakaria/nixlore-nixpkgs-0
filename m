From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mmengine: skip failing test
Date: Mon, 08 Jun 2026 14:57:16 +0000
Message-ID: <529561.patch.a9076c26ad03@nixpkgs.nixlore.dev>
In-Reply-To: <529561@nixpkgs.nixlore.dev>
References: <529561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529561/commits/a9076c26ad03ee4387020f21811370dc2c91a4ab
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mmengine/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/mmengine/default.nix b/pkgs/development/python-modules/mmengine/default.nix
index dcede7e2c76c..b2dbd44709e5 100644
--- a/pkgs/development/python-modules/mmengine/default.nix
+++ b/pkgs/development/python-modules/mmengine/default.nix
@@ -160,6 +160,9 @@ buildPythonPackage (finalAttrs: {
   ];
 
   disabledTests = [
+    # AssertionError: No valid profiler activities found
+    "test_with_runner"
+
     # Require network access
     "test_fileclient"
     "test_http_backend"
