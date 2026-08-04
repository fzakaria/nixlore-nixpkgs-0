From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.sre-yield: modernize
Date: Tue, 04 Aug 2026 16:07:40 +0000
Message-ID: <549193.patch.f5c0af4057d9@nixpkgs.nixlore.dev>
In-Reply-To: <549193@nixpkgs.nixlore.dev>
References: <549193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549193/commits/f5c0af4057d9d65fbf157f4ef975b27f7f4ec12f
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sre-yield/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/sre-yield/default.nix b/pkgs/development/python-modules/sre-yield/default.nix
index fa7b9e45826d..97ebefa50f1c 100644
--- a/pkgs/development/python-modules/sre-yield/default.nix
+++ b/pkgs/development/python-modules/sre-yield/default.nix
@@ -11,6 +11,8 @@ buildPythonPackage (finalAttrs: {
   version = "1.2";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
     pname = "sre_yield";
     inherit (finalAttrs) version;
@@ -21,6 +23,8 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [ unittestCheckHook ];
 
+  pythonImportsCheck = [ "sre_yield" ];
+
   meta = {
     description = "Python library to efficiently generate all values that can match a given regular expression";
     mainProgram = "demo_sre_yield";
