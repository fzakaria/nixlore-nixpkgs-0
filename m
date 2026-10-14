From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/42] zed-editor: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:53 +0000
Message-ID: <574150.patch.8638ba1a4b3b@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/8638ba1a4b3b0122ebfbd81e3b67bdbc718fb49a
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/ze/zed-editor/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 7f3a00c9b82b..cccbdb333278 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -302,6 +302,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
       mkdir -p "$out/share/applications"
       ${lib.getExe envsubst} < "crates/zed/resources/zed.desktop.in" > "$out/share/applications/dev.zed.Zed.desktop"
     )
+
+    # extracted from crates/zed/resources/flatpak/manifest-template.json and script/flatpak/bundle-flatpak
+    (
+      export APP_ID="dev.zed.Zed"
+      export APP_NAME="Zed"
+      export BRANDING_LIGHT="#99c1f1"
+      export BRANDING_DARK="#1a5fb4"
+      metainfo="$out/share/metainfo/$APP_ID.metainfo.xml"
+      mkdir -p "$out/share/metainfo"
+      ${lib.getExe envsubst} < "crates/zed/resources/flatpak/zed.metainfo.xml.in" > "$metainfo"
+      sed -i -e '/@release_info@/{r crates/zed/resources/flatpak/release-info/${channel}' -e 'd}' "$metainfo"
+    )
   ''
   + lib.optionalString buildRemoteServer ''
     install -Dm755 $release_target/remote_server $remote_server/bin/${finalAttrs.remoteServerExecutableName}
