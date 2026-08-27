From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.numpy-typing-compat: modernize
Date: Thu, 27 Aug 2026 04:15:05 +0000
Message-ID: <556908.patch.e9f62cd47858@nixpkgs.nixlore.dev>
In-Reply-To: <556908@nixpkgs.nixlore.dev>
References: <556908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556908/commits/e9f62cd478581634fcc384e9a3fcbc6ab1a05691
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/numpy-typing-compat/default.nix         | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/numpy-typing-compat/default.nix b/pkgs/development/python-modules/numpy-typing-compat/default.nix
index b684b6fa1684..0daef8cd3413 100644
--- a/pkgs/development/python-modules/numpy-typing-compat/default.nix
+++ b/pkgs/development/python-modules/numpy-typing-compat/default.nix
@@ -5,15 +5,14 @@
   uv-build,
   numpy,
 }:
-
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "numpy-typing-compat";
   version = "20251206.2.4";
   pyproject = true;
 
   src = fetchPypi {
     pname = "numpy_typing_compat";
-    inherit version;
+    version = finalAttrs.version;
     hash = "sha256-WYgtI6r/BUolNtqAVkASzc4zSHZXvk15xZJbuHBfyrw=";
   };
 
@@ -39,4 +38,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ tm-drtina ];
   };
-}
+})
