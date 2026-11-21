From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiohttp-remotes: 1.3.0 -> 1.4.0
Date: Sat, 21 Nov 2026 20:53:08 +0000
Message-ID: <591462.patch.1393815394f5@nixpkgs.nixlore.dev>
In-Reply-To: <591462@nixpkgs.nixlore.dev>
References: <591462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591462/commits/1393815394f5474c1ca5cf11a634c93d4facd5b1
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/aiohttp-remotes/default.nix       | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp-remotes/default.nix b/pkgs/development/python-modules/aiohttp-remotes/default.nix
index 85dcc32792e1..c81eaae3c45e 100644
--- a/pkgs/development/python-modules/aiohttp-remotes/default.nix
+++ b/pkgs/development/python-modules/aiohttp-remotes/default.nix
@@ -7,28 +7,32 @@
   pytest-aiohttp,
   pytest-cov-stub,
   pytestCheckHook,
-  typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "aiohttp-remotes";
-  version = "1.3.0";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "aiohttp-remotes";
     tag = "v${version}";
-    hash = "sha256-/bcYrpZfO/sXc0Tcpr67GBqCu4ZSAVmUj9kzupIHHnM=";
+    hash = "sha256-eFDUc18zGGLkc5Ip87r+UAX6+yzbFGhHo9g8m20hFk0=";
   };
 
+  # flit-core 4 is not packaged yet, 3.x builds this package fine
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"flit_core >=4.1.0,<5"' '"flit_core"'
+  '';
+
   build-system = [
     flit-core
   ];
 
   dependencies = [
     aiohttp
-    typing-extensions
   ];
 
   nativeCheckInputs = [
