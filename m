From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/69] python3Packages.crossandra: use finalAttrs
Date: Sun, 04 Jan 2026 23:17:54 +0000
Message-ID: <476981.patch.c56e54b5cb6a@nixpkgs.nixlore.dev>
In-Reply-To: <476981@nixpkgs.nixlore.dev>
References: <476981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476981/commits/c56e54b5cb6ac17db5d31e28684cfff24692815b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crossandra/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/crossandra/default.nix b/pkgs/development/python-modules/crossandra/default.nix
index 58c00243aaa4..6c32ad924276 100644
--- a/pkgs/development/python-modules/crossandra/default.nix
+++ b/pkgs/development/python-modules/crossandra/default.nix
@@ -7,7 +7,7 @@
   mypy,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "crossandra";
   version = "2.2.1";
   pyproject = true;
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "trag1c";
     repo = "crossandra";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-/JhrjXRH7Rs2bUil9HRneBC9wlVYEyfwivjzb+eyRv8=";
   };
 
@@ -33,10 +33,10 @@ buildPythonPackage rec {
   '';
 
   meta = {
-    changelog = "https://github.com/trag1c/crossandra/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/trag1c/crossandra/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Fast and simple enum/regex-based tokenizer with decent configurability";
     license = lib.licenses.mit;
     homepage = "https://trag1c.github.io/crossandra";
     maintainers = with lib.maintainers; [ sigmanificient ];
   };
-}
+})
