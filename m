From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/39] python3Packages.ibis-framework: ignore numpy deprecation
Date: Thu, 02 Jul 2026 11:07:18 +0000
Message-ID: <537770.patch.6a682deaa502@nixpkgs.nixlore.dev>
In-Reply-To: <537770@nixpkgs.nixlore.dev>
References: <537770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537770/commits/6a682deaa50218398a80269cb9989dd692a982f8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ibis-framework/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
index 70d05e492e23..61c2d9daedea 100644
--- a/pkgs/development/python-modules/ibis-framework/default.nix
+++ b/pkgs/development/python-modules/ibis-framework/default.nix
@@ -148,10 +148,11 @@ buildPythonPackage (finalAttrs: {
     "-Wignore:fetch_arrow_table:DeprecationWarning"
     # DeprecationWarning: fetch_record_batch() is deprecated, use to_arrow_reader() instead.
     "-Wignore:fetch_record_batch:DeprecationWarning"
-  ]
-  ++ lib.optionals (pythonAtLeast "3.14") [
     # DeprecationWarning: '_UnionGenericAlias' is deprecated and slated for removal in Python 3.17
+    # DeprecationWarning: The 'generic' unit for NumPy timedelta is deprecated, and will raise an error in the future. This includes implicit conversion of bare integers (e.g. `+ 1`).Please use a specific unit instead.
     "-Wignore::DeprecationWarning"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
     # Multiple tests with warnings fail without it
     "-Wignore::pytest.PytestUnraisableExceptionWarning"
   ];
