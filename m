From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-synapse: move setuptools-rust back to build-system
Date: Mon, 19 Jan 2026 21:56:33 +0000
Message-ID: <481773.patch.3eb9fe4c8a08@nixpkgs.nixlore.dev>
In-Reply-To: <481773@nixpkgs.nixlore.dev>
References: <481773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481773/commits/3eb9fe4c8a087b6dd3a1d38ca7647b2c5b61308e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 222f131923003c991dc47b190acf0d34a56baaf6)
---
 pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix b/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
index d64089b18cf8..7a80b5e08cb1 100644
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
