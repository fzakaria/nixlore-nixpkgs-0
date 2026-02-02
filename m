From: "William Fish" <william.michael.fish@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] variety: install missing desktop file
Date: Mon, 02 Feb 2026 15:08:03 +0000
Message-ID: <486304.patch.54c16c05259d@nixpkgs.nixlore.dev>
In-Reply-To: <486304@nixpkgs.nixlore.dev>
References: <486304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486304/commits/54c16c05259d54137d068c9ebb255456a2d0b0de
X-GitHub-Login: willfish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/variety/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/va/variety/package.nix b/pkgs/by-name/va/variety/package.nix
index e344922b9ccb..76f45e9f8017 100644
--- a/pkgs/by-name/va/variety/package.nix
+++ b/pkgs/by-name/va/variety/package.nix
@@ -89,6 +89,11 @@ python3Packages.buildPythonApplication rec {
       --replace-fail "{VARIETY_PATH}" "variety"
   '';
 
+  postInstall = ''
+    mkdir -p $out/share/applications
+    intltool-merge --desktop-style po variety.desktop.in $out/share/applications/variety.desktop
+  '';
+
   pythonImportsCheck = [ "variety" ];
 
   meta = {
