From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lmstudio: fix build
Date: Wed, 29 Jul 2026 19:02:47 +0000
Message-ID: <547173.patch.1921e99d30bc@nixpkgs.nixlore.dev>
In-Reply-To: <547173@nixpkgs.nixlore.dev>
References: <547173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547173/commits/1921e99d30bc710f3b2a5b9c5762bd811f846158
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lmstudio/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/lmstudio/default.nix b/pkgs/development/python-modules/lmstudio/default.nix
index cdf9593bf631..a5a1442e9e2b 100644
--- a/pkgs/development/python-modules/lmstudio/default.nix
+++ b/pkgs/development/python-modules/lmstudio/default.nix
@@ -22,6 +22,7 @@ buildPythonPackage (finalAttrs: {
   pname = "lmstudio";
   version = "1.6.0b1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "lmstudio-ai";
@@ -49,6 +50,11 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
+  pytestFlags = [
+    # pytest.PytestRemovedIn10Warning: Passing a non-Collection iterable to parametrize is deprecated
+    "-Wignore::pytest.PytestRemovedIn10Warning"
+  ];
+
   disabledTests = [
     # lmstudio.LMStudioRuntimeError: Local API host port is not yet resolved.
     "test_session_disconnected_async"
