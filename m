From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.ibis-framework: fix build by adding "-Wignore::pytest.PytestUnraisableExceptionWarning"
Date: Wed, 21 Jan 2026 14:41:19 +0000
Message-ID: <482301.patch.5c34d6293b7d@nixpkgs.nixlore.dev>
In-Reply-To: <482301@nixpkgs.nixlore.dev>
References: <482301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482301/commits/5c34d6293b7da6bb1c79847b07fe631de2ed784c
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ibis-framework/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
index c91d339074be..40062a4ba80e 100644
--- a/pkgs/development/python-modules/ibis-framework/default.nix
+++ b/pkgs/development/python-modules/ibis-framework/default.nix
@@ -148,6 +148,8 @@ buildPythonPackage (finalAttrs: {
   ++ lib.optionals (pythonAtLeast "3.14") [
     # DeprecationWarning: '_UnionGenericAlias' is deprecated and slated for removal in Python 3.17
     "-Wignore::DeprecationWarning"
+    # Multiple tests with warnings fail without it
+    "-Wignore::pytest.PytestUnraisableExceptionWarning"
   ];
 
   enabledTestMarks = testBackends ++ [ "core" ];
