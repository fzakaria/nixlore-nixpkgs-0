From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lx-music-desktop: add long description about Electron's ozone platform selection
Date: Sat, 04 Jul 2026 05:47:46 +0000
Message-ID: <538310.patch.0eeb3dd88592@nixpkgs.nixlore.dev>
In-Reply-To: <538310@nixpkgs.nixlore.dev>
References: <538310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538310/commits/0eeb3dd88592d1e68f93b5a8645130e5d7a242d6
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lx-music-desktop/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/lx/lx-music-desktop/package.nix b/pkgs/by-name/lx/lx-music-desktop/package.nix
index 8da158fba7be..548b4252325a 100644
--- a/pkgs/by-name/lx/lx-music-desktop/package.nix
+++ b/pkgs/by-name/lx/lx-music-desktop/package.nix
@@ -125,6 +125,13 @@ buildNpmPackage (finalAttrs: {
   meta = {
     broken = stdenv.hostPlatform.isDarwin;
     description = "Music software based on Electron and Vue";
+    longDescription = ''
+      Some functionalities (e.g. lyrics window) are broken when lx-music-desktop
+      runs using a Wayland ozone platform due to Electron's lack of support
+      for Wayland. If you do need these features, please consider unsetting
+      `NIXOS_OZONE_WL` and passing `--ozone-platform=x11` from the command line
+      to restore the expected behavior.
+    '';
     homepage = "https://github.com/lyswhut/lx-music-desktop";
     changelog = "https://github.com/lyswhut/lx-music-desktop/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
