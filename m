From: "Che_0129" <95518809+Che-0129@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-arc-theme
Date: Fri, 07 Nov 2025 07:11:50 +0000
Message-ID: <459388.patch.0a8ae0d55dd0@nixpkgs.nixlore.dev>
In-Reply-To: <459388@nixpkgs.nixlore.dev>
References: <459388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459388/commits/0a8ae0d55dd00f878a776ca5c68558010b2cce21
X-GitHub-Login: Che-0129
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add fcitx5-arc-theme package definition
---
 pkgs/by-name/fc/fcitx5-arc-theme/package.nix | 32 ++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/fc/fcitx5-arc-theme/package.nix

diff --git a/pkgs/by-name/fc/fcitx5-arc-theme/package.nix b/pkgs/by-name/fc/fcitx5-arc-theme/package.nix
new file mode 100644
index 000000000000..3e2196a9dd75
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5-arc-theme/package.nix
@@ -0,0 +1,32 @@
+{
+    stdenvNoCC,
+    fetchFromGitHub,
+    lib,
+}:
+
+stdenvNoCC.mkDerivation {
+    pname = "fcitx5-arc-theme";
+    version = "0-unstable-2025-11-07";
+
+    src = fetchFromGitHub {
+        owner = "Kienyew";
+        repo = "fcitx5-arc-theme";
+        rev = "78a54e89a8d3717ab149976c26d6b4b2fde13f11";
+        hash = "sha256-Fb5nP099D/hvw+WrJ2VxvwiNqaG4SzrLNhsPUe1j/6Q=";
+    };
+
+    installPhase = ''
+        runHook preInstall
+        mkdir -pv $out/share/fcitx5/themes/
+        cp -rv Arc* $out/share/fcitx5/themes
+        runHook postInstall
+    '';
+
+    meta = with lib; {
+        description = "Fcitx5 theme based on Arc theme";
+        homepage = "https://github.com/Kienyew/fcitx5-arc-theme";
+        license = licenses.mit;
+        maintainers = with maintainers; [ Che-0129 ];
+        platforms = platforms.all;
+    };
+}
