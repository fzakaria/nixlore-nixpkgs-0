From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.exa-py: 2.12.0-unstable-2026-04-15 -> 2.13.1-unstable-2026-06-03
Date: Fri, 05 Jun 2026 23:17:26 +0000
Message-ID: <528620.patch.d6ced4c232dc@nixpkgs.nixlore.dev>
In-Reply-To: <528620@nixpkgs.nixlore.dev>
References: <528620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528620/commits/d6ced4c232dcaa9ffafc64a4bafff06dd5c8ae3e
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/exa-py/default.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/exa-py/default.nix b/pkgs/development/python-modules/exa-py/default.nix
index 0dbe5c755d83..2566261e5276 100644
--- a/pkgs/development/python-modules/exa-py/default.nix
+++ b/pkgs/development/python-modules/exa-py/default.nix
@@ -27,7 +27,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "exa-py";
-  version = "2.12.0-unstable-2026-04-15";
+  version = "2.13.1-unstable-2026-06-03";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -35,18 +35,10 @@ buildPythonPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "exa-labs";
     repo = "exa-py";
-    rev = "af7f88999763f1cb7e3c4a67f4aa24cef5f6eb11";
-    hash = "sha256-7rLEvjngSRObFdT1DcrZfqWBCsvWVxdNIgxBNhNNk+4=";
+    rev = "42fde906ecd069c15ad4888e1585b395a0db7edf";
+    hash = "sha256-6o4SKAeP5q+57LCbbw5vP7r/dEA1HiQNa9CkopbTlxg=";
   };
 
-  # https://github.com/pytest-dev/pytest-asyncio/issues/658
-  # default behaviour changes with new python version.
-  # planning on trying to vendor upstream
-  postPatch = ''
-    substituteInPlace tests/unit/test_search_monitors.py --replace-fail \
-      'get_event_loop().run_until_complete' 'run'
-  '';
-
   build-system = [
     poetry-core
   ];
