From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.dbt-semantic-interfaces: drop
Date: Wed, 06 May 2026 01:52:41 +0000
Message-ID: <517105.patch.508aa2c8f77f@nixpkgs.nixlore.dev>
In-Reply-To: <517105@nixpkgs.nixlore.dev>
References: <517105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517105/commits/508aa2c8f77f04f9b27ffd7660190fe808f535f3
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dbt-semantic-interfaces/default.nix       | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/dbt-semantic-interfaces/default.nix b/pkgs/development/python-modules/dbt-semantic-interfaces/default.nix
index 2198c6665e70..fa3dd4773342 100644
--- a/pkgs/development/python-modules/dbt-semantic-interfaces/default.nix
+++ b/pkgs/development/python-modules/dbt-semantic-interfaces/default.nix
@@ -12,6 +12,7 @@
   more-itertools,
   pydantic,
   pytestCheckHook,
+  pythonAtLeast,
   pyyaml,
   typing-extensions,
 }:
@@ -21,6 +22,10 @@ buildPythonPackage (finalAttrs: {
   version = "0.10.5";
   pyproject = true;
 
+  # This project uses pydantic.v1 which doesn't support Python 3.14 or later:
+  # https://pydantic.dev/articles/pydantic-v2-12-release#support-for-python-314
+  disabled = pythonAtLeast "3.14";
+
   src = fetchFromGitHub {
     owner = "dbt-labs";
     repo = "dbt-semantic-interfaces";
