From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pytenable: fix build with pytest 9
Date: Thu, 20 Aug 2026 00:02:36 +0000
Message-ID: <554529.patch.59e3b6066b04@nixpkgs.nixlore.dev>
In-Reply-To: <554529@nixpkgs.nixlore.dev>
References: <554529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554529/commits/59e3b6066b04744eaf54c92cb66eac4d8f03b028
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pytest 9.1.1 dropped the PytestRemovedIn9Warning class, so the "-Wignore::pytest.PytestRemovedIn9Warning"
flag aborted the run before collection:

  AttributeError: module 'pytest' has no attribute 'PytestRemovedIn9Warning'

Dropping the flag exposes what it had been hiding. Applying a mark to a fixture is no longer a warning but
a collection error in pytest 9:

  ERROR tests/sc - Failed: Marks cannot be applied to fixtures.

tests/sc/conftest.py stacks @pytest.mark.filterwarnings('ignore::DeprecationWarning') under
@pytest.fixture on security_center, admin and api_uuid. The mark never took effect there, and
pyproject.toml already sets the equivalent "ignore::DeprecationWarning:tenable.*" filter globally, so
removing the three decorators preserves behaviour. Upstream still pins pytest>=8,<9 and has no issue
tracking this.

Validation: nix-build -A python3Packages.pytenable (1336 passed, 14 skipped), nix-build -A audiness
---
 pkgs/development/python-modules/pytenable/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytenable/default.nix b/pkgs/development/python-modules/pytenable/default.nix
index f0a576c45d60..b0a94549f3a7 100644
--- a/pkgs/development/python-modules/pytenable/default.nix
+++ b/pkgs/development/python-modules/pytenable/default.nix
@@ -37,6 +37,12 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-KRZbrJgIxdNAnlmP7Ww/JasoDJqJZkBkd0qXm9gfXp4=";
   };
 
+  postPatch = ''
+    # pytest 9 rejects marks on fixtures, where they never had any effect
+    substituteInPlace tests/sc/conftest.py \
+      --replace-fail "@pytest.mark.filterwarnings('ignore::DeprecationWarning')" ""
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -65,10 +71,6 @@ buildPythonPackage (finalAttrs: {
     responses
   ];
 
-  pytestFlags = [
-    "-Wignore::pytest.PytestRemovedIn9Warning"
-  ];
-
   disabledTestPaths = [
     # Disable tests that requires network access
     "tests/io/"
