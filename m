From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314.pkgs.gotify: disable
Date: Sun, 04 Jan 2026 06:27:20 +0000
Message-ID: <476787.patch.86ad2edebb9f@nixpkgs.nixlore.dev>
In-Reply-To: <476787@nixpkgs.nixlore.dev>
References: <476787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476787/commits/86ad2edebb9f5576a4c4c8d577b9fe4edd176754
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gotify/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/gotify/default.nix b/pkgs/development/python-modules/gotify/default.nix
index d2dcf8b0803d..ff964c5b4e30 100644
--- a/pkgs/development/python-modules/gotify/default.nix
+++ b/pkgs/development/python-modules/gotify/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
   flit-core,
   nix-update-script,
   httpx,
@@ -17,6 +18,7 @@ buildPythonPackage rec {
   pname = "gotify";
   version = "0.6.0";
   pyproject = true;
+  disabled = pythonAtLeast "3.14";
 
   src = fetchFromGitHub {
     owner = "d-k-bo";
