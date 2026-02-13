From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-synapse: 1.146.0 -> 1.147.1
Date: Fri, 13 Feb 2026 15:23:29 +0000
Message-ID: <490139.patch.d92111bc81f8@nixpkgs.nixlore.dev>
In-Reply-To: <490139@nixpkgs.nixlore.dev>
References: <490139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490139/commits/d92111bc81f81aa954ee3f9feda2c3e7f4650ed8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
  - https://github.com/element-hq/synapse/releases/tag/v1.147.0
  - https://github.com/element-hq/synapse/releases/tag/v1.147.1
Full changelog: https://github.com/element-hq/synapse/compare/v1.146.0...v1.147.1

(cherry picked from commit 14a72b883317541e86f3757b27f0f388a54128a9)
---
 pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix b/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
index a8bac7c23b37..625d10702bb8 100644
--- a/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
+++ b/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
@@ -14,19 +14,19 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "matrix-synapse";
-  version = "1.146.0";
+  version = "1.147.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "element-hq";
     repo = "synapse";
     rev = "v${version}";
-    hash = "sha256-XeDXXiGmY4Lsn5qNVvsBUdQYlTz40fuVVus7jRsUNW4=";
+    hash = "sha256-PD+XyUk1DyhqQ100uJYwXdT6FjhRXuafajH0TM8zJOI=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-CnytwGtv/ZoJl03XFLLMTHDiRhWDgWlJD8L/QRiebyM=";
+    hash = "sha256-nB7gLPDK8sB65xZkTn5W4MCqx4QwWKDUr8hB8KIu0qY=";
   };
 
   build-system =
@@ -52,8 +52,6 @@ python3Packages.buildPythonApplication rec {
     libiconv
   ];
 
-  pythonRemoveDeps = [ "setuptools-rust" ];
-
   dependencies =
     with python3Packages;
     [
