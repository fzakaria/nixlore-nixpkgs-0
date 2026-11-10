From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] python3Packages.quango: disable updateScript, forge is not supported
Date: Tue, 10 Nov 2026 03:33:50 +0000
Message-ID: <585891.patch.c69147f0750b@nixpkgs.nixlore.dev>
In-Reply-To: <585891@nixpkgs.nixlore.dev>
References: <585891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585891/commits/c69147f0750b0e74ce1b4e1b5fcc2ab441ba7614
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/development/python-modules/quango/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/quango/default.nix b/pkgs/development/python-modules/quango/default.nix
index eb64439d8821..fe4f2b3db14b 100644
--- a/pkgs/development/python-modules/quango/default.nix
+++ b/pkgs/development/python-modules/quango/default.nix
@@ -65,6 +65,9 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "quango" ];
 
+  # nix-update does not support this forge
+  passthru.updateScript = null;
+
   meta = {
     description = "Nice generic user interface for Tango devices";
     homepage = "https://forge.frm2.tum.de/review/plugins/gitiles/frm2/tango/apps/quango";
