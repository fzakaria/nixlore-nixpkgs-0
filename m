From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] catppuccin-sddm: add `disableBackground` option
Date: Sun, 14 Sep 2025 07:21:47 +0000
Message-ID: <442829.patch.efdf6512fb95@nixpkgs.nixlore.dev>
In-Reply-To: <442829@nixpkgs.nixlore.dev>
References: <442829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442829/commits/efdf6512fb95b641457cda7a64fe68be8e47df63
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The default upstream behaviour applies a transparent overlay
  background.

- Presently, there is no straightforward way to disable this.

- This commit introduces a `disableBackground` option, defaulting to
  `false` to preserve upstream behaviour.

- When set to `true`, it sets `CustomBackground=false` in the
  configuration file, preventing the background path from being loaded.
---
 pkgs/by-name/ca/catppuccin-sddm/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ca/catppuccin-sddm/package.nix b/pkgs/by-name/ca/catppuccin-sddm/package.nix
index 5b456fecf142..88a7152552ea 100644
--- a/pkgs/by-name/ca/catppuccin-sddm/package.nix
+++ b/pkgs/by-name/ca/catppuccin-sddm/package.nix
@@ -11,6 +11,7 @@
   font ? "Noto Sans",
   fontSize ? "9",
   background ? null,
+  disableBackground ? false,
   loginBackground ? false,
   userIcon ? false,
   clockEnabled ? true,
@@ -67,6 +68,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         --replace-fail 'Background="backgrounds/wall.png"' 'Background="${background}"'
     ''}
 
+    ${lib.optionalString disableBackground ''
+      substituteInPlace $configFile \
+        --replace-fail 'CustomBackground="true"' 'CustomBackground="false"'
+    ''}
+
     ${lib.optionalString loginBackground ''
       substituteInPlace $configFile \
         --replace-fail 'LoginBackground="false"' 'LoginBackground="true"'
