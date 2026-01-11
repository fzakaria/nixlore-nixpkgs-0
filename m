From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.sigstore-models: migrate to finalAttrs
Date: Sun, 11 Jan 2026 11:06:55 +0000
Message-ID: <478988.patch.6018aa9c2b85@nixpkgs.nixlore.dev>
In-Reply-To: <478988@nixpkgs.nixlore.dev>
References: <478988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478988/commits/6018aa9c2b8567b1f1d909ea459ea577b64adac5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sigstore-models/default.nix            | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/sigstore-models/default.nix b/pkgs/development/python-modules/sigstore-models/default.nix
index 2fcbf514d4af..112fc565d008 100644
--- a/pkgs/development/python-modules/sigstore-models/default.nix
+++ b/pkgs/development/python-modules/sigstore-models/default.nix
@@ -8,7 +8,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "sigstore-models";
   version = "0.0.6";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "astral-sh";
     repo = "sigstore-models";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-XuCTS5rADDaCVRZprgEtJVUdGWX3ORij7kXPn87y+m4=";
   };
 
@@ -34,8 +34,8 @@ buildPythonPackage rec {
   meta = {
     description = "Pydantic-based, protobuf-free data models for Sigstore";
     homepage = "https://github.com/astral-sh/sigstore-models";
-    changelog = "https://github.com/astral-sh/sigstore-models/releases/tag/${src.tag}";
+    changelog = "https://github.com/astral-sh/sigstore-models/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
