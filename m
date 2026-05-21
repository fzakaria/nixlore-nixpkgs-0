From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiorwlock: 1.5.0 -> 1.5.1
Date: Thu, 21 May 2026 14:08:39 +0000
Message-ID: <522672.patch.26200906e964@nixpkgs.nixlore.dev>
In-Reply-To: <522672@nixpkgs.nixlore.dev>
References: <522672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522672/commits/26200906e964424745bcfb597c522bf97f9e0746
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aio-libs/aiorwlock/compare/v1.5.1...v1.5.1

Changelog: https://github.com/aio-libs/aiorwlock/releases/tag/v1.5.1
---
 .../python-modules/aiorwlock/default.nix           | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/aiorwlock/default.nix b/pkgs/development/python-modules/aiorwlock/default.nix
index 4266a374b7ee..0384a9dbce97 100644
--- a/pkgs/development/python-modules/aiorwlock/default.nix
+++ b/pkgs/development/python-modules/aiorwlock/default.nix
@@ -5,32 +5,22 @@
   pytest-asyncio,
   pytestCheckHook,
   poetry-core,
-  fetchpatch,
 }:
 
 buildPythonPackage rec {
   pname = "aiorwlock";
-  version = "1.5.0";
+  version = "1.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "aiorwlock";
     tag = "v${version}";
-    hash = "sha256-QwjwuXjaxE1Y+Jzn8hJXY4wKltAT8mdOM7jJ9MF+DhA=";
+    hash = "sha256-+favszX1mVuuLWqKCIk+i5frX+y2kOArAUVIAJG1otY=";
   };
 
   build-system = [ poetry-core ];
 
-  patches = [
-    # Fix cross-event-loop race condition in lock acquisition
-    # https://github.com/aio-libs/aiorwlock/pull/503
-    (fetchpatch {
-      url = "https://github.com/aio-libs/aiorwlock/commit/05608d401e4a68c69c6b9f421dd20535a9dbe523.patch?full_index=1";
-      hash = "sha256-97c6Li6nq7ViNvUIdPL8f/ATOSsmiAMaJeBFj+jPJcM=";
-    })
-  ];
-
   nativeCheckInputs = [
     pytest-asyncio
     pytestCheckHook
