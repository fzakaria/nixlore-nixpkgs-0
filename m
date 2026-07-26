From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.requests-http-message-signatures: add pyprojectVersionPatchHook
Date: Sun, 26 Jul 2026 09:48:55 +0000
Message-ID: <545891.patch.313322018295@nixpkgs.nixlore.dev>
In-Reply-To: <545891@nixpkgs.nixlore.dev>
References: <545891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545891/commits/3133220182951160885f1e6824f808f2a6d9f78f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../requests-http-message-signatures/default.nix             | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/requests-http-message-signatures/default.nix b/pkgs/development/python-modules/requests-http-message-signatures/default.nix
index 94662782c827..b77c47c6339d 100644
--- a/pkgs/development/python-modules/requests-http-message-signatures/default.nix
+++ b/pkgs/development/python-modules/requests-http-message-signatures/default.nix
@@ -1,9 +1,10 @@
 {
   lib,
   buildPythonPackage,
+  cryptography,
   fetchFromGitLab,
   poetry-core,
-  cryptography,
+  pyprojectVersionPatchHook,
   requests,
 }:
 
@@ -22,6 +23,8 @@ buildPythonPackage rec {
 
   build-system = [ poetry-core ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [
     cryptography
     requests
