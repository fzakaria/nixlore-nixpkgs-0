From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] penelope: migrate to finalAttrs
Date: Sun, 18 Jan 2026 02:46:43 +0000
Message-ID: <481210.patch.e9cb83f3dc94@nixpkgs.nixlore.dev>
In-Reply-To: <481210@nixpkgs.nixlore.dev>
References: <481210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481210/commits/e9cb83f3dc9414890198aab68c60b789c7f44d80
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/penelope/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pe/penelope/package.nix b/pkgs/by-name/pe/penelope/package.nix
index d61d7c13140e..3f0a4361c627 100644
--- a/pkgs/by-name/pe/penelope/package.nix
+++ b/pkgs/by-name/pe/penelope/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "penelope";
   version = "0.18.0";
   pyproject = true;
@@ -12,7 +12,7 @@ python3.pkgs.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "brightio";
     repo = "penelope";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ryUG/OQsU6mecr+kSe5CD41a53xNRrPs1esL+V1lmdQ=";
   };
 
@@ -30,10 +30,10 @@ python3.pkgs.buildPythonApplication rec {
   meta = {
     description = "Penelope Shell Handler";
     homepage = "https://github.com/brightio/penelope";
-    changelog = "https://github.com/brightio/penelope/releases/tag/v${version}";
+    changelog = "https://github.com/brightio/penelope/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "penelope.py";
     platforms = lib.platforms.all;
   };
-}
+})
