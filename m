From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] android-studio: remove impure xattr and codesign calls on darwin
Date: Tue, 27 Oct 2026 03:03:47 +0000
Message-ID: <579498.patch.de43bced110a@nixpkgs.nixlore.dev>
In-Reply-To: <579498@nixpkgs.nixlore.dev>
References: <579498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579498/commits/de43bced110a8540d3c760d4dcdbfc7798ca8a55
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build on darwin.
The binary is already signed by Google, so no need to sign again.
---
 pkgs/applications/editors/android-studio/darwin.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/darwin.nix b/pkgs/applications/editors/android-studio/darwin.nix
index 11e03e6c640d..b0b7a4a8734f 100644
--- a/pkgs/applications/editors/android-studio/darwin.nix
+++ b/pkgs/applications/editors/android-studio/darwin.nix
@@ -57,7 +57,6 @@ let
 
       mkdir -p "$out/Applications/${appName}" "$out/bin"
       cp -R "''${apps[0]}/." "$out/Applications/${appName}"
-      /usr/bin/xattr -cr "$out/Applications/${appName}"
       makeWrapper \
         "$out/Applications/${appName}/Contents/MacOS/studio" \
         "$out/bin/studio"
@@ -145,8 +144,6 @@ let
         echo -n "$startScript" > "$appDir/MacOS/studio"
         chmod +x "$appDir/MacOS/studio"
         ln -s "../Applications/${appName}/Contents/MacOS/studio" "$out/bin/${pname}"
-
-        /usr/bin/codesign --force --sign - "$out/Applications/${appName}"
       '';
 in
 mkAndroidStudioWrapper { inherit androidStudio; }
