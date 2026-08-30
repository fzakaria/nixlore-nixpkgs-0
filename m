From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.tlv8: enable tests
Date: Sun, 30 Aug 2026 13:43:24 +0000
Message-ID: <558035.patch.f861c35304e5@nixpkgs.nixlore.dev>
In-Reply-To: <558035@nixpkgs.nixlore.dev>
References: <558035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558035/commits/f861c35304e5a15eec9e244d44b551b9c13287e3
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tlv8/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tlv8/default.nix b/pkgs/development/python-modules/tlv8/default.nix
index 0410c0de31d6..0a08f00eb6ff 100644
--- a/pkgs/development/python-modules/tlv8/default.nix
+++ b/pkgs/development/python-modules/tlv8/default.nix
@@ -23,7 +23,10 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
-  checkInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # upstream mixes the `*_test.py` and `*_tests.py` suffixes
+  pytestFlags = [ "-opython_files=*_test.py *_tests.py" ];
 
   pythonImportsCheck = [ "tlv8" ];
 
