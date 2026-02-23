From: "Renato Alves" <alves.rjc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] firefox_decrypt: fix mainProgram
Date: Mon, 23 Feb 2026 10:59:03 +0000
Message-ID: <493279.patch.f6f9813e0e7e@nixpkgs.nixlore.dev>
In-Reply-To: <493279@nixpkgs.nixlore.dev>
References: <493279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493279/commits/f6f9813e0e7e5eab90e48d0e82cdffcb3303692e
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/486232#review-thread-or-comment-id-1815512107
---
 nixos/tests/firefox_decrypt.nix             | 2 +-
 pkgs/by-name/fi/firefox_decrypt/package.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/firefox_decrypt.nix b/nixos/tests/firefox_decrypt.nix
index 4612f122214e..afc3bfaf485c 100644
--- a/nixos/tests/firefox_decrypt.nix
+++ b/nixos/tests/firefox_decrypt.nix
@@ -62,7 +62,7 @@
     credentials = list(
         csv.DictReader(
             io.StringIO(
-                machine.succeed("firefox_decrypt -f csv ~/.config/mozilla/firefox"),
+                machine.succeed("firefox-decrypt -f csv ~/.config/mozilla/firefox"),
                 newline="",
             ),
             delimiter=";",
diff --git a/pkgs/by-name/fi/firefox_decrypt/package.nix b/pkgs/by-name/fi/firefox_decrypt/package.nix
index 40a2d6d40f71..d69f874cffdf 100644
--- a/pkgs/by-name/fi/firefox_decrypt/package.nix
+++ b/pkgs/by-name/fi/firefox_decrypt/package.nix
@@ -43,7 +43,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   meta = {
     homepage = "https://github.com/unode/firefox_decrypt";
     description = "Tool to extract passwords from profiles of Mozilla Firefox and derivates";
-    mainProgram = "firefox_decrypt";
+    mainProgram = "firefox-decrypt";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       schnusch
