From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.llama-index-legacy: add missing openai and pandas dependencies
Date: Tue, 27 Oct 2026 17:31:41 +0000
Message-ID: <579724.patch.2e6557096d31@nixpkgs.nixlore.dev>
In-Reply-To: <579724@nixpkgs.nixlore.dev>
References: <579724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579724/commits/2e6557096d317852569a3e1297c8d9c629506fe7
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both are runtime requirements in pyproject.toml, but they were only
available because llama-index-core propagated them. The next
llama-index-core commit stops propagating them, which would fail the
runtime dependency check.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/llama-index-legacy/default.nix         | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/llama-index-legacy/default.nix b/pkgs/development/python-modules/llama-index-legacy/default.nix
index 4a9169f7d04e..356e8c341b5c 100644
--- a/pkgs/development/python-modules/llama-index-legacy/default.nix
+++ b/pkgs/development/python-modules/llama-index-legacy/default.nix
@@ -3,6 +3,8 @@
   buildPythonPackage,
   fetchPypi,
   llama-index-core,
+  openai,
+  pandas,
   poetry-core,
 }:
 
@@ -21,7 +23,11 @@ buildPythonPackage rec {
 
   build-system = [ poetry-core ];
 
-  dependencies = [ llama-index-core ];
+  dependencies = [
+    llama-index-core
+    openai
+    pandas
+  ];
 
   # Tests are only available in the mono repo
   doCheck = false;
