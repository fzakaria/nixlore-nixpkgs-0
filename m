From: =?utf-8?q?=E9=AA=91=E5=A3=AB=E5=A7=AC?= <2067834160@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.click-threading: drop docs dir before check phase
Date: Thu, 09 Jul 2026 03:09:13 +0000
Message-ID: <539806.patch.1cb613d05408@nixpkgs.nixlore.dev>
In-Reply-To: <539806@nixpkgs.nixlore.dev>
References: <539806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539806/commits/1cb613d0540824b47cc8157d2844e61f623d965f
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/click-threading/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/click-threading/default.nix b/pkgs/development/python-modules/click-threading/default.nix
index 8a4a5070b276..c60133c50ec0 100644
--- a/pkgs/development/python-modules/click-threading/default.nix
+++ b/pkgs/development/python-modules/click-threading/default.nix
@@ -23,6 +23,10 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  preCheck = ''
+    rm -rf docs
+  '';
+
   pythonImportsCheck = [ "click_threading" ];
 
   meta = {
