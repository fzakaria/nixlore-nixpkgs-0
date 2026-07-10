From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.types-retry: migrate to pyproject
Date: Fri, 10 Jul 2026 14:14:59 +0000
Message-ID: <540366.patch.6ec1c2cf41be@nixpkgs.nixlore.dev>
In-Reply-To: <540366@nixpkgs.nixlore.dev>
References: <540366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540366/commits/6ec1c2cf41be98a47ce41bef0f110c78739fda9f
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-retry/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/types-retry/default.nix b/pkgs/development/python-modules/types-retry/default.nix
index 1eb6f6218491..3fcff608c193 100644
--- a/pkgs/development/python-modules/types-retry/default.nix
+++ b/pkgs/development/python-modules/types-retry/default.nix
@@ -2,12 +2,13 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "types-retry";
   version = "0.9.9.20250322";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "types_retry";
@@ -15,6 +16,8 @@ buildPythonPackage rec {
     hash = "sha256-LqpvS4MsGHEhBWmIu+bS0Lb06wNjH9yXUuKsKAL3tyY=";
   };
 
+  build-system = [ setuptools ];
+
   # Modules doesn't have tests
   doCheck = false;
 
