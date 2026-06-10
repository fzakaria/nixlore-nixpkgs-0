From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.labgrid: add nix-update-script
Date: Wed, 10 Jun 2026 13:21:28 +0000
Message-ID: <530356.patch.5b43cfd6704a@nixpkgs.nixlore.dev>
In-Reply-To: <530356@nixpkgs.nixlore.dev>
References: <530356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530356/commits/5b43cfd6704a643783b516fd154320b97347ccd3
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable automatic update capabilities for the bot.
---
 pkgs/development/python-modules/labgrid/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/labgrid/default.nix b/pkgs/development/python-modules/labgrid/default.nix
index 08a45405ea9a..de7cd3d1fc33 100644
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
@@ -41,6 +42,8 @@ buildPythonPackage rec {
     hash = "sha256-cLofkkp2T6Y9nQ5LIS7w9URZlt8DQNN8dm3NnrvcKWY=";
   };
 
+  passthru.updateScript = nix-update-script { };
+
   # Remove after package bump
   patches = [
     (fetchpatch {
