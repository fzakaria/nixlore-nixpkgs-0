From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/69] python3Packages.pywinctl: use finalAttrs
Date: Sun, 04 Jan 2026 23:18:32 +0000
Message-ID: <476981.patch.329cf05371d9@nixpkgs.nixlore.dev>
In-Reply-To: <476981@nixpkgs.nixlore.dev>
References: <476981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476981/commits/329cf05371d94bfbf3c1adddf1871673517780ef
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywinctl/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pywinctl/default.nix b/pkgs/development/python-modules/pywinctl/default.nix
index fa3bc56b0f59..7fd8b154652f 100644
--- a/pkgs/development/python-modules/pywinctl/default.nix
+++ b/pkgs/development/python-modules/pywinctl/default.nix
@@ -10,7 +10,7 @@
   typing-extensions,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   version = "0.4.01";
   pname = "pywinctl";
   pyproject = true;
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Kalmat";
     repo = "pywinctl";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-l9wUnEjOpKrjulruUX+AqQIjduDfX+iMmSv/V32jpdc=";
   };
 
@@ -42,4 +42,4 @@ buildPythonPackage rec {
     description = "Cross-Platform module to get info on and control windows on screen";
     maintainers = with lib.maintainers; [ sigmanificient ];
   };
-}
+})
