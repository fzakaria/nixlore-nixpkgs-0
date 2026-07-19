From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gtk-pipe-viewer: modernize
Date: Sun, 19 Jul 2026 17:07:48 +0000
Message-ID: <543552.patch.739a72f368c5@nixpkgs.nixlore.dev>
In-Reply-To: <543552@nixpkgs.nixlore.dev>
References: <543552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543552/commits/739a72f368c5e10539c15cb27acd3c4332ea656a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Introduce gtk-pipe-viewer as a thin override of pipe-viewer with `withGtk3 = true`
- Move into pkgs/by-name (`gt/gtk-pipe-viewer`)
- Remove legacy gtk-pipe-viewer entry from all-packages.nix (pkgs/by-name now exposes it)
- No functional changes

Assisted-by: Gemini 3.1 Pro
---
 pkgs/by-name/gt/gtk-pipe-viewer/package.nix | 7 +++++++
 pkgs/top-level/all-packages.nix             | 2 --
 2 files changed, 7 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/gt/gtk-pipe-viewer/package.nix

diff --git a/pkgs/by-name/gt/gtk-pipe-viewer/package.nix b/pkgs/by-name/gt/gtk-pipe-viewer/package.nix
new file mode 100644
index 000000000000..98544fc51c9e
--- /dev/null
+++ b/pkgs/by-name/gt/gtk-pipe-viewer/package.nix
@@ -0,0 +1,7 @@
+{
+  pipe-viewer,
+}:
+
+pipe-viewer.override {
+  withGtk3 = true;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2c340046ce94..9046b3cb7248 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8637,8 +8637,6 @@ with pkgs;
 
   gimpPlugins = recurseIntoAttrs (callPackage ../applications/graphics/gimp/plugins { });
 
-  gtk-pipe-viewer = pipe-viewer.override { withGtk3 = true; };
-
   jetbrains = (
     recurseIntoAttrs (
       callPackages ../applications/editors/jetbrains {
