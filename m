From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.langchain-mongodb: ignore DeprecationWarning (fatal in Python 3.14)
Date: Sat, 03 Jan 2026 04:56:38 +0000
Message-ID: <476504.patch.24fa97f9764c@nixpkgs.nixlore.dev>
In-Reply-To: <476504@nixpkgs.nixlore.dev>
References: <476504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476504/commits/24fa97f9764c4d22f89911d5d63308a530cc242d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/langchain-mongodb/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/langchain-mongodb/default.nix b/pkgs/development/python-modules/langchain-mongodb/default.nix
index ec1d410d2046..e47503549425 100644
--- a/pkgs/development/python-modules/langchain-mongodb/default.nix
+++ b/pkgs/development/python-modules/langchain-mongodb/default.nix
@@ -88,6 +88,11 @@ buildPythonPackage rec {
     "tests/unit_tests/test_index.py"
   ];
 
+  pytestFlags = [
+    # DeprecationWarning: 'asyncio.get_event_loop_policy' is deprecated
+    "-Wignore::DeprecationWarning"
+  ];
+
   pythonImportsCheck = [ "langchain_mongodb" ];
 
   passthru = {
