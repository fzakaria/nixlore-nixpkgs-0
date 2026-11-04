From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python3Packages.adbc-driver-manager: tell nixpkgs-update to skip it
Date: Wed, 04 Nov 2026 01:48:40 +0000
Message-ID: <582952.patch.64182cd3d031@nixpkgs.nixlore.dev>
In-Reply-To: <582952@nixpkgs.nixlore.dev>
References: <582952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582952/commits/64182cd3d0316db0fef736b352ebdb1abf876502
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/adbc-driver-manager/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/adbc-driver-manager/default.nix b/pkgs/development/python-modules/adbc-driver-manager/default.nix
index 2badd9b1fada..76cef6818130 100644
--- a/pkgs/development/python-modules/adbc-driver-manager/default.nix
+++ b/pkgs/development/python-modules/adbc-driver-manager/default.nix
@@ -17,6 +17,8 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
   __structuredAttrs = true;
 
+  # Updates should be correlated with arrow-adbc top-level attribute, so:
+  # nixpkgs-update: no auto update
   src = fetchPypi {
     pname = "adbc_driver_manager";
     inherit (finalAttrs) version;
