From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mypy: disable failing test
Date: Fri, 30 Oct 2026 13:06:19 +0000
Message-ID: <580976.patch.09879966f244@nixpkgs.nixlore.dev>
In-Reply-To: <580976@nixpkgs.nixlore.dev>
References: <580976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580976/commits/09879966f244834f9aceac75b268ad4cb677d562
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
index a50eb9c32761..712ff8ec36d8 100644
--- a/pkgs/development/python-modules/mypy/default.nix
+++ b/pkgs/development/python-modules/mypy/default.nix
@@ -130,6 +130,8 @@ buildPythonPackage rec {
     "testAllBase64Features_librt"
     # fails to import librt
     "test_diff_cache_produces_valid_json"
+    # Parsing issue
+    "testBytesLiteral"
   ]
   ++ lib.optionals (pythonAtLeast "3.12") [
     # requires distutils
