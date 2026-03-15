From: "Dvd-Znf" <email@dvdznf.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] visual-paradigm-ce: added passthru.updateScript
Date: Sun, 15 Mar 2026 22:58:55 +0000
Message-ID: <500237.patch.b3479f562b06@nixpkgs.nixlore.dev>
In-Reply-To: <500237@nixpkgs.nixlore.dev>
References: <500237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500237/commits/b3479f562b06698a85e4ede4467b6f3954e8ba83
X-GitHub-Login: Dvd-Znf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/visual-paradigm-ce/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/vi/visual-paradigm-ce/package.nix b/pkgs/by-name/vi/visual-paradigm-ce/package.nix
index c69d660051e0..04e0d38884b6 100644
--- a/pkgs/by-name/vi/visual-paradigm-ce/package.nix
+++ b/pkgs/by-name/vi/visual-paradigm-ce/package.nix
@@ -5,6 +5,7 @@
   copyDesktopItems,
   makeDesktopItem,
   openjdk,
+  writeScript,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -24,6 +25,17 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-n6cijv9ndliqcvcbIOnMB/mwIjkOzWe1AcJZB+HdHBg=";
     };
 
+  passthru.updateScript = writeScript "update-visual-paradigm-ce" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p curl gnused common-updater-scripts
+
+    set -eu -o pipefail
+
+    version = "$(curl -Ls -o /dev/null -w %{url_effective} https://www.visual-paradigm.com/downloads/vpce/checksum.html | sed -E 's#.*/vpce([0-9]+\.[0-9]+)/([0-9]+)/.*#\1.\2#')"
+
+    update-source-version visual-paradigm-ce "$version"
+  '';
+
   nativeBuildInputs = [
     copyDesktopItems
   ];
