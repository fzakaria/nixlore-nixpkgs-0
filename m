From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.labgrid: add nix-update-script
Date: Thu, 11 Jun 2026 06:56:32 +0000
Message-ID: <530622.patch.7553d269564e@nixpkgs.nixlore.dev>
In-Reply-To: <530622@nixpkgs.nixlore.dev>
References: <530622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530622/commits/7553d269564e130a8daca5a3218dee72803caa97
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable automatic update capabilities for the bot.

(cherry picked from commit 5b43cfd6704a643783b516fd154320b97347ccd3)
---
 pkgs/development/python-modules/labgrid/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/labgrid/default.nix b/pkgs/development/python-modules/labgrid/default.nix
index e886c06e3618..afeab08c5e3e 100644
--- a/pkgs/development/python-modules/labgrid/default.nix
+++ b/pkgs/development/python-modules/labgrid/default.nix
@@ -10,6 +10,7 @@
   grpcio-reflection,
   jinja2,
   lib,
+  nix-update-script,
   mock,
   openssh,
   pexpect,
@@ -40,6 +41,8 @@ buildPythonPackage rec {
     hash = "sha256-cLofkkp2T6Y9nQ5LIS7w9URZlt8DQNN8dm3NnrvcKWY=";
   };
 
+  passthru.updateScript = nix-update-script { };
+
   # Remove after package bump
   patches = [
     (fetchpatch {
