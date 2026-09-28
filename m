From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/33] exegol: make use of `lib.licenses.mkLicense`
Date: Mon, 28 Sep 2026 21:05:02 +0000
Message-ID: <568021.patch.78f59c8237cf@nixpkgs.nixlore.dev>
In-Reply-To: <568021@nixpkgs.nixlore.dev>
References: <568021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568021/commits/78f59c8237cf589b55c07b50a05cbfdfe1e49bd7
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exegol/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
index 17957ffdf24a..7d26bd1e9d6b 100644
--- a/pkgs/by-name/ex/exegol/package.nix
+++ b/pkgs/by-name/ex/exegol/package.nix
@@ -67,13 +67,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
     changelog = "https://github.com/ThePorgs/Exegol/releases/tag/${finalAttrs.src.tag}";
     license = with lib.licenses; [
       gpl3Only
-      {
+      (mkLicense {
+        shortName = "esl10";
         fullName = "Exegol Software License (ESL) - Version 1.0";
         url = "https://docs.exegol.com/legal/software-license";
         # Please use exegol4 if you prefer to avoid the unfree version of Exegol.
         free = false;
         redistributable = false;
-      }
+      })
     ];
     mainProgram = "exegol";
     maintainers = with lib.maintainers; [
