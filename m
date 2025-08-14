From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rewaita: don't copy ro flag from files in /nix/store
Date: Thu, 14 Aug 2025 16:58:42 +0000
Message-ID: <433739.patch.eb10ef6d6828@nixpkgs.nixlore.dev>
In-Reply-To: <433739@nixpkgs.nixlore.dev>
References: <433739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433739/commits/eb10ef6d6828754705d66718335a7e8dcc598d43
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rewaita/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/re/rewaita/package.nix b/pkgs/by-name/re/rewaita/package.nix
index 216ac1f98c51..8709a6ea7dad 100644
--- a/pkgs/by-name/re/rewaita/package.nix
+++ b/pkgs/by-name/re/rewaita/package.nix
@@ -29,6 +29,15 @@ python3Packages.buildPythonApplication {
     hash = "sha256-adSXq+DFw3IQxNuUkP1FcKlIh9h4Zb0tJKswYs3S92E=";
   };
 
+  # Prevent the app from copying the RO flag of files from /nix/store
+  postPatch = ''
+    substituteInPlace src/interface_to_shell_theme.py \
+      --replace-fail 'shutil.copy2' 'shutil.copyfile'
+
+    substituteInPlace src/window.py \
+      --replace-fail 'shutil.copy' 'shutil.copyfile'
+  '';
+
   strictDeps = true;
 
   nativeBuildInputs = [
