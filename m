From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pandas-stubs: pin pytest to 9.0
Date: Fri, 24 Jul 2026 15:21:36 +0000
Message-ID: <545267.patch.0f00451ae070@nixpkgs.nixlore.dev>
In-Reply-To: <545267@nixpkgs.nixlore.dev>
References: <545267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545267/commits/0f00451ae0701aa51d0a9e3c013e11ab3a09b0cb
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pandas-stubs/default.nix          | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pandas-stubs/default.nix b/pkgs/development/python-modules/pandas-stubs/default.nix
index e77851a61808..afc1fcb17466 100644
--- a/pkgs/development/python-modules/pandas-stubs/default.nix
+++ b/pkgs/development/python-modules/pandas-stubs/default.nix
@@ -12,7 +12,8 @@
   types-pytz,
 
   # tests
-  pytestCheckHook,
+  # pytestCheckHook,
+  pytest9_0CheckHook,
   beautifulsoup4,
   html5lib,
   jinja2,
@@ -32,7 +33,14 @@
   xarray,
   xlsxwriter,
 }:
-
+let
+  # pytest 9.1 turns non-list/tuple argvalues in @parametrize into
+  # PytestRemovedIn10Warning, which pandas-stubs' warning filter treats
+  # as a fatal error during test collection.
+  # Pin to 9.0 until upstream converts the affected
+  # generators to lists/tuples
+  pytestCheckHook = pytest9_0CheckHook;
+in
 buildPythonPackage rec {
   pname = "pandas-stubs";
   version = "3.0.3.260530";
