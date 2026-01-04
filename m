From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pytest-aio: 1.9.0 -> 2.0.0
Date: Sun, 04 Jan 2026 17:39:13 +0000
Message-ID: <476911.patch.39c0ab7e9a06@nixpkgs.nixlore.dev>
In-Reply-To: <476911@nixpkgs.nixlore.dev>
References: <476911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476911/commits/39c0ab7e9a06ef561b13a6b47f99949614179ffa
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pytest-aio/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-aio/default.nix b/pkgs/development/python-modules/pytest-aio/default.nix
index e7b6a6bcbc2b..053d96ad8e17 100644
--- a/pkgs/development/python-modules/pytest-aio/default.nix
+++ b/pkgs/development/python-modules/pytest-aio/default.nix
@@ -16,16 +16,16 @@
 
 buildPythonPackage rec {
   pname = "pytest-aio";
-  version = "1.9.0";
+  version = "2.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "klen";
     repo = "pytest-aio";
-    tag = version;
-    hash = "sha256-6RxYn8/HAvXv1AEgSIEOLiaBkGgTcqQhWK+xbtxgj/o=";
+    rev = "43681bcfc6d2ee07bf9397a1b42d1ccfbb891deb";
+    hash = "sha256-IBtiy4pyXblIkYQunFO6HpBkCnBcEpTqcFtVELrULkk=";
   };
 
   build-system = [ poetry-core ];
@@ -42,6 +42,9 @@ buildPythonPackage rec {
     anyio
     hypothesis
     pytestCheckHook
+  ]
+  # https://github.com/python-trio/trio-asyncio/issues/160
+  ++ lib.optionals (pythonOlder "3.14") [
     trio-asyncio
   ]
   ++ lib.concatAttrValues optional-dependencies;
