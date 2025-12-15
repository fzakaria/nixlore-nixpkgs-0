From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] showtime: delete unreproducible __pycache__
Date: Mon, 15 Dec 2025 22:35:47 +0000
Message-ID: <471170.patch.e38446f1750f@nixpkgs.nixlore.dev>
In-Reply-To: <471170@nixpkgs.nixlore.dev>
References: <471170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471170/commits/e38446f1750f9f7ae0ed4eb2558b30d1b49ed1f5
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #469081
---
 pkgs/by-name/sh/showtime/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sh/showtime/package.nix b/pkgs/by-name/sh/showtime/package.nix
index ad483746311d..8988fee92d3b 100644
--- a/pkgs/by-name/sh/showtime/package.nix
+++ b/pkgs/by-name/sh/showtime/package.nix
@@ -69,6 +69,13 @@ python3Packages.buildPythonApplication rec {
     export HOME="$TEMPDIR"
   '';
 
+  # HACK: To get rid of unreproducible __pycache__ created by pythonImportsCheck.
+  # See https://github.com/NixOS/nixpkgs/issues/469081
+  deletePycachePhase = ''
+    find $out/lib -type d -name __pycache__ -prune -exec rm -vr {} \;
+  '';
+  postPhases = [ "deletePycachePhase" ];
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "showtime";
