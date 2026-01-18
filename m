From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-synapse: move setuptools-rust back to build-system
Date: Sun, 18 Jan 2026 17:47:53 +0000
Message-ID: <481373.patch.222f13192300@nixpkgs.nixlore.dev>
In-Reply-To: <481373@nixpkgs.nixlore.dev>
References: <481373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481373/commits/222f131923003c991dc47b190acf0d34a56baaf6
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix b/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
index 3317a0b118ea..c15411e0183f 100644
--- a/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
+++ b/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
@@ -33,6 +33,7 @@ python3Packages.buildPythonApplication rec {
     with python3Packages;
     [
       poetry-core
+      setuptools-rust
     ]
     ++ [
       rustPlatform.maturinBuildHook
@@ -51,7 +52,7 @@ python3Packages.buildPythonApplication rec {
     libiconv
   ];
 
-  pythonRemoveDeps = [ "setuptools_rust" ];
+  pythonRemoveDeps = [ "setuptools-rust" ];
 
   dependencies =
     with python3Packages;
@@ -82,7 +83,6 @@ python3Packages.buildPythonApplication rec {
       pyrsistent
       pyyaml
       service-identity
-      setuptools-rust
       signedjson
       sortedcontainers
       treq
