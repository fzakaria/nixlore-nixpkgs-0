From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hifiscan: migrate to pyproject
Date: Thu, 11 Jun 2026 09:40:22 +0000
Message-ID: <530673.patch.7f32265fba00@nixpkgs.nixlore.dev>
In-Reply-To: <530673@nixpkgs.nixlore.dev>
References: <530673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530673/commits/7f32265fba001d7c9efc3709830a8967d03b5e68
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hifiscan/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hifiscan/package.nix b/pkgs/by-name/hi/hifiscan/package.nix
index a91b9515ed1d..f535bdf92e25 100644
--- a/pkgs/by-name/hi/hifiscan/package.nix
+++ b/pkgs/by-name/hi/hifiscan/package.nix
@@ -7,9 +7,11 @@
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "hifiscan";
   version = "1.5.2";
-  format = "setuptools";
+  pyproject = true;
 
-  pythonPath = with python3Packages; [
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
     eventkit
     numpy
     sounddevice
