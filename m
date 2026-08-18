From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hekatomb: modernize
Date: Tue, 18 Aug 2026 22:34:51 +0000
Message-ID: <554096.patch.b9b011b15f56@nixpkgs.nixlore.dev>
In-Reply-To: <554096@nixpkgs.nixlore.dev>
References: <554096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554096/commits/b9b011b15f569fb759855e4e850c72723e329ba3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hekatomb/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/he/hekatomb/package.nix b/pkgs/by-name/he/hekatomb/package.nix
index 5853390ebb00..af138d117a1a 100644
--- a/pkgs/by-name/he/hekatomb/package.nix
+++ b/pkgs/by-name/he/hekatomb/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-python3.pkgs.buildPythonApplication {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "hekatomb";
   version = "1.5.14-unstable-2024-02-14";
   pyproject = true;
@@ -21,9 +21,9 @@ python3.pkgs.buildPythonApplication {
     "impacket"
   ];
 
-  nativeBuildInputs = with python3.pkgs; [ poetry-core ];
+  build-system = with python3.pkgs; [ poetry-core ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
     chardet
     dnspython
     impacket
@@ -45,4 +45,4 @@ python3.pkgs.buildPythonApplication {
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "hekatomb";
   };
-}
+})
