From: "Yash Garg" <me@yashgarg.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] actual-server: fix build on darwin
Date: Tue, 22 Sep 2026 05:48:06 +0000
Message-ID: <565731.patch.8261a9ea8a11@nixpkgs.nixlore.dev>
In-Reply-To: <565731@nixpkgs.nixlore.dev>
References: <565731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565731/commits/8261a9ea8a117e5d4098c33d3070a42af5d29fd4
X-GitHub-Login: yash-garg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/actual-server/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
index 505933076cad..f67a5d263dd5 100644
--- a/pkgs/by-name/ac/actual-server/package.nix
+++ b/pkgs/by-name/ac/actual-server/package.nix
@@ -90,6 +90,17 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Disable the install script for sharp to prevent it from trying to download binaries
     cat <<< $(${lib.getExe jq} '.dependenciesMeta."sharp".built = false' ./package.json) > ./package.json
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # On macOS, Nix renames themes/ to themes~nix~case~hack~1/ when it
+    # collides with Themes/ on the case-insensitive filesystem, breaking
+    # CSS imports like `@actual-app/components/themes/dark.css`. Restore
+    # themes/ by removing the unused Themes/Theming.mdx (a Storybook file)
+    # and renaming the case-hacked directory.
+    rm packages/component-library/src/Themes/Theming.mdx
+    rmdir packages/component-library/src/Themes
+    mv packages/component-library/src/themes~nix~case~hack~1 \
+       packages/component-library/src/themes
   '';
 
   buildPhase = ''
