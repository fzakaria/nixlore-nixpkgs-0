From: "Daniel Fahey" <dpf@helmcontrol.ltd>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.mcp-types: `inherit (mcp)`
Date: Wed, 26 Aug 2026 21:55:53 +0000
Message-ID: <556839.patch.7d879a5ce033@nixpkgs.nixlore.dev>
In-Reply-To: <556839@nixpkgs.nixlore.dev>
References: <556839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556839/commits/7d879a5ce0335b9bfa837693e8363b454a59b3be
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/mcp-types/default.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/mcp-types/default.nix b/pkgs/development/python-modules/mcp-types/default.nix
index 50f48a7618c1..de9c6149a975 100644
--- a/pkgs/development/python-modules/mcp-types/default.nix
+++ b/pkgs/development/python-modules/mcp-types/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  mcp,
 
   # build-system
   hatchling,
@@ -14,19 +15,10 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mcp-types";
-  version = "2.1.1";
   pyproject = true;
   __structuredAttrs = true;
 
-  src = fetchFromGitHub {
-    owner = "modelcontextprotocol";
-    repo = "python-sdk";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-v3qS18hgOxLjm+IEa/knkfyh0Cz2QFtyqxXTZJepevU=";
-  };
-
-  # TODO: uncomment after bootstrap
-  # inherit (mcp) version src;
+  inherit (mcp) version src;
 
   sourceRoot = "${finalAttrs.src.name}/src/mcp-types";
 
