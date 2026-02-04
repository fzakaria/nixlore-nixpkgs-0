From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python313Packages.mcpadapt: migrate to finalAttrs
Date: Wed, 04 Feb 2026 08:20:58 +0000
Message-ID: <486854.patch.23d0913b9403@nixpkgs.nixlore.dev>
In-Reply-To: <486854@nixpkgs.nixlore.dev>
References: <486854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486854/commits/23d0913b9403839afeb18f9eff70c644bae9bf3e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mcpadapt/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mcpadapt/default.nix b/pkgs/development/python-modules/mcpadapt/default.nix
index 4863ee92db80..56044600bc1d 100644
--- a/pkgs/development/python-modules/mcpadapt/default.nix
+++ b/pkgs/development/python-modules/mcpadapt/default.nix
@@ -16,7 +16,7 @@
   torchaudio,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mcpadapt";
   version = "0.1.20";
   pyproject = true;
@@ -24,7 +24,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "grll";
     repo = "mcpadapt";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-mUwGKr+QBkqMKhfEEIlF/jZDW7enKYdngNIoxG5hMU4=";
   };
 
@@ -59,8 +59,8 @@ buildPythonPackage rec {
   meta = {
     description = "MCP servers tool";
     homepage = "https://github.com/grll/mcpadapt";
-    changelog = "https://github.com/grll/mcpadapt/releases/tag/${src.tag}";
+    changelog = "https://github.com/grll/mcpadapt/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
