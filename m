From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] alacritty-graphics: migrate override to by-name
Date: Wed, 28 Oct 2026 22:37:10 +0000
Message-ID: <580264.patch.9bde192680a4@nixpkgs.nixlore.dev>
In-Reply-To: <580264@nixpkgs.nixlore.dev>
References: <580264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580264/commits/9bde192680a42d1c449d79940465f70f8ced344d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alacritty-graphics/package.nix | 7 +++++++
 pkgs/top-level/all-packages.nix                | 2 --
 2 files changed, 7 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/al/alacritty-graphics/package.nix

diff --git a/pkgs/by-name/al/alacritty-graphics/package.nix b/pkgs/by-name/al/alacritty-graphics/package.nix
new file mode 100644
index 000000000000..ba30453d05ee
--- /dev/null
+++ b/pkgs/by-name/al/alacritty-graphics/package.nix
@@ -0,0 +1,7 @@
+{
+  alacritty,
+}:
+
+alacritty.override {
+  withGraphics = true;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 08a0e957ff59..8f3d3de84ae4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -288,8 +288,6 @@ with pkgs;
         ''
       );
 
-  alacritty-graphics = callPackage ../by-name/al/alacritty/package.nix { withGraphics = true; };
-
   cve = with python3Packages; toPythonApplication cvelib;
 
   bloodhound-py = with python3Packages; toPythonApplication bloodhound;
