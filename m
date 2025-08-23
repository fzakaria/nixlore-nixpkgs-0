From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vdirsyncer: pin pytest-asyncio to 0.26
Date: Sat, 23 Aug 2025 14:35:20 +0000
Message-ID: <436209.patch.975b50526152@nixpkgs.nixlore.dev>
In-Reply-To: <436209@nixpkgs.nixlore.dev>
References: <436209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436209/commits/975b5052615294ec8be426fd95922a4303020ff0
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vdirsyncer` tests rely on `event_loop` fixture which was removed in the
1.0.0 release.

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/development/python-modules/vdirsyncer/default.nix |  4 ++--
 pkgs/top-level/python-packages.nix                     | 10 ++++++++++
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vdirsyncer/default.nix b/pkgs/development/python-modules/vdirsyncer/default.nix
index b93b03108767..6c8194ff5845 100644
--- a/pkgs/development/python-modules/vdirsyncer/default.nix
+++ b/pkgs/development/python-modules/vdirsyncer/default.nix
@@ -19,7 +19,7 @@
   aiostream,
   aiohttp-oauthlib,
   aiohttp,
-  pytest-asyncio,
+  pytest-asyncio_0_26,
   trustme,
   aioresponses,
   vdirsyncer,
@@ -63,7 +63,7 @@ buildPythonPackage rec {
     pytestCheckHook
     pytest-cov-stub
     pytest-subtesthack
-    pytest-asyncio
+    pytest-asyncio_0_26
     trustme
     aioresponses
   ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3ab625e0ebb8..998ef59790ce 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14253,6 +14253,16 @@ self: super: with self; {
     };
   });
 
+  pytest-asyncio_0_26 = pytest-asyncio.overridePythonAttrs (old: rec {
+    version = "0.26.0";
+    src = pkgs.fetchFromGitHub {
+      owner = "pytest-dev";
+      repo = "pytest-asyncio";
+      rev = "refs/tags/v${version}";
+      hash = "sha256-GEhFwwQCXwtqfSiew/sOvJYV3JREqOGD4fQONlRR/Mw=";
+    };
+  });
+
   pytest-base-url = callPackage ../development/python-modules/pytest-base-url { };
 
   pytest-bdd = callPackage ../development/python-modules/pytest-bdd { };
