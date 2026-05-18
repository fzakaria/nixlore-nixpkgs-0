From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyquil: disable on python 3.13+
Date: Mon, 18 May 2026 14:05:01 +0000
Message-ID: <521590.patch.d2c5d512f833@nixpkgs.nixlore.dev>
In-Reply-To: <521590@nixpkgs.nixlore.dev>
References: <521590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521590/commits/d2c5d512f833aaedcbf82de9478812b1a4f8fc7b
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyquil/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pyquil/default.nix b/pkgs/development/python-modules/pyquil/default.nix
index ce438b6f3c74..0c380bcddc69 100644
--- a/pkgs/development/python-modules/pyquil/default.nix
+++ b/pkgs/development/python-modules/pyquil/default.nix
@@ -14,6 +14,7 @@
   pytest-asyncio,
   pytest-mock,
   pytestCheckHook,
+  pythonAtLeast,
   qcs-sdk-python,
   respx,
   rpcq,
@@ -28,6 +29,9 @@ buildPythonPackage rec {
   version = "4.17.0";
   pyproject = true;
 
+  # qcs-sdk-python (PyO3) caps at 3.12; upstream also pins python <3.13
+  disabled = pythonAtLeast "3.13";
+
   src = fetchFromGitHub {
     owner = "rigetti";
     repo = "pyquil";
