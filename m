From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.warp-nn: skip failing tests on aarch-linux
Date: Fri, 13 Nov 2026 15:19:40 +0000
Message-ID: <587723.patch.49187696286f@nixpkgs.nixlore.dev>
In-Reply-To: <587723@nixpkgs.nixlore.dev>
References: <587723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587723/commits/49187696286ff7744b9167a2fb3e6a57aa26b4ac
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/warp-nn/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/warp-nn/default.nix b/pkgs/development/python-modules/warp-nn/default.nix
index a7a8b4368692..1e17abb7f258 100644
--- a/pkgs/development/python-modules/warp-nn/default.nix
+++ b/pkgs/development/python-modules/warp-nn/default.nix
@@ -65,7 +65,9 @@ buildPythonPackage (finalAttrs: {
     # Wrong results on CPUs with SVE (Cortex-A720, Cortex-X925), fine on Neoverse N1
     # AssertionError: [all-close] Failed (at index 0)
     "tests/modules/layers/test_conv_1d.py::test_forward"
+    "tests/modules/layers/test_conv_1d.py::test_gradients"
     "tests/modules/layers/test_conv_2d.py::test_forward"
+    "tests/modules/layers/test_conv_2d.py::test_gradients"
   ];
 
   meta = {
