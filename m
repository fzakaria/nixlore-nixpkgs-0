From: "9R" <github@9-r.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/dash/default.nix
Date: Tue, 09 Sep 2025 18:07:45 +0000
Message-ID: <441543.patch.34d880e0dd3f@nixpkgs.nixlore.dev>
In-Reply-To: <441543@nixpkgs.nixlore.dev>
References: <441543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441543/commits/34d880e0dd3ff28e0ce1fc30c98e9e16cff645a5
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/development/python-modules/dash/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dash/default.nix b/pkgs/development/python-modules/dash/default.nix
index 758059f872cd..81fe97520fd9 100644
--- a/pkgs/development/python-modules/dash/default.nix
+++ b/pkgs/development/python-modules/dash/default.nix
@@ -111,8 +111,8 @@ buildPythonPackage rec {
     pytest-mock
     mock
     pyyaml
-    psutil
-  ];
+  ]
+  ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   disabledTestPaths = [
     "tests/unit/test_browser.py"
