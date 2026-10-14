From: "Eleina Mironia" <ellie@eleina.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwig-studio6: add updateScript
Date: Wed, 14 Oct 2026 16:30:39 +0000
Message-ID: <574055.patch.2614a6b2258e@nixpkgs.nixlore.dev>
In-Reply-To: <574055@nixpkgs.nixlore.dev>
References: <574055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574055/commits/2614a6b2258edffd8d7fc9e80be90ade143c3e12
X-GitHub-Login: eleinah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwig-studio6/package.nix | 25 ++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/by-name/bi/bitwig-studio6/package.nix b/pkgs/by-name/bi/bitwig-studio6/package.nix
index a4931f31598b..89b10ab0c41e 100644
--- a/pkgs/by-name/bi/bitwig-studio6/package.nix
+++ b/pkgs/by-name/bi/bitwig-studio6/package.nix
@@ -31,6 +31,7 @@
   stdenv,
   vulkan-loader,
   wrapGAppsHook3,
+  writeScript,
   writeShellScript,
   xcb-imdkit,
   zlib,
@@ -135,6 +136,30 @@ stdenv.mkDerivation (finalAttrs: {
         --prefix PATH : ${lib.makeBinPath [ bubblewrap ]}
     '';
 
+  passthru.updateScript =
+    let
+      currentMajorVersion = lib.versions.major finalAttrs.version;
+      nextMajorVersion = toString (lib.toInt currentMajorVersion + 1);
+    in
+    writeScript "update-bitwig-studio" ''
+      #!/usr/bin/env nix-shell
+      #!nix-shell -i bash -p curl common-updater-scripts
+
+      set -euo pipefail
+
+      bitwig_studio_version=$(curl -Ls https://bitwig.com/download | grep -oE '/[^/a-zA-Z][0-9.]+/' | head -n1 | tr -d '/')
+
+      if [[ ''${bitwig_studio_version/.*/} -gt ${currentMajorVersion} ]]; then
+        echo "Bitwig Studio ${currentMajorVersion} has stopped receiving updates due to ${nextMajorVersion} being out." >&2
+        echo "The latest version is: $bitwig_studio_version" >&2
+        exit 1
+      fi
+
+      pkg_hash=$(nix-prefetch-url https://bitwig.com/dl/Bitwig%20Studio/"$bitwig_studio_version"/installer_linux)
+      pkg_hash=$(nix --extra-experimental-features nix-command hash convert "sha256:$pkg_hash")
+      update-source-version bitwig-studio6 "$bitwig_studio_version" "$pkg_hash" --system=x86_64-linux --ignore-same-version
+    '';
+
   meta = {
     description = "Digital audio workstation";
     longDescription = ''
