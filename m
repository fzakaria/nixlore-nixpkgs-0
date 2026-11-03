From: "Chen Pan" <pan0xc@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qq: fix desktop entry paths
Date: Tue, 03 Nov 2026 13:38:08 +0000
Message-ID: <582685.patch.ea00b6b97bd9@nixpkgs.nixlore.dev>
In-Reply-To: <582685@nixpkgs.nixlore.dev>
References: <582685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582685/commits/ea00b6b97bd9094f60b9d1611098e765c9664632
X-GitHub-Login: pan0xc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use desktop entry names instead of hardcoded paths.
The executable and icon are provided through the Nix profile.
---
 pkgs/by-name/qq/qq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qq/qq/package.nix b/pkgs/by-name/qq/qq/package.nix
index ff933c90fa6f..4778c679459a 100644
--- a/pkgs/by-name/qq/qq/package.nix
+++ b/pkgs/by-name/qq/qq/package.nix
@@ -210,8 +210,8 @@ else
         cp -r opt $out/opt
         cp -r usr/share $out/share
         substituteInPlace $out/share/applications/qq.desktop \
-          --replace-fail "/opt/QQ/qq" "$out/bin/qq" \
-          --replace-fail "/usr/share" "$out/share"
+          --replace-fail "Exec=/opt/QQ/qq" "Exec=qq" \
+          --replace-fail "Icon=/usr/share/icons/hicolor/512x512/apps/qq.png" "Icon=qq"
         makeShellWrapper $out/opt/QQ/qq $out/bin/qq \
           --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH" \
           --prefix LD_PRELOAD : "${lib.makeLibraryPath [ libssh2 ]}/libssh2.so.1" \
