From: "Indi" <indiesneault@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pandoralauncher-unwrapped: init at 2.7.3
Date: Tue, 13 Jan 2026 20:55:59 +0000
Message-ID: <479811.patch.2ad0526c76ba@nixpkgs.nixlore.dev>
In-Reply-To: <479811@nixpkgs.nixlore.dev>
References: <479811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479811/commits/2ad0526c76bae537fca7e4c757d0358f960e94ba
X-GitHub-Login: Ind-E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pa/pandoralauncher-unwrapped/package.nix  | 66 +++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/pa/pandoralauncher-unwrapped/package.nix

diff --git a/pkgs/by-name/pa/pandoralauncher-unwrapped/package.nix b/pkgs/by-name/pa/pandoralauncher-unwrapped/package.nix
new file mode 100644
index 000000000000..4715d6beaa73
--- /dev/null
+++ b/pkgs/by-name/pa/pandoralauncher-unwrapped/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  libxkbcommon,
+  openssl,
+  dbus,
+  libxcb,
+  jdk8,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "pandoralauncher-unwrapped";
+  version = "2.7.3";
+
+  src = fetchFromGitHub {
+    owner = "Moulberry";
+    repo = "PandoraLauncher";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pdeKtN/Zv97LGX4bscR8DwNzHx/Yk15ckDM7MP7oDgg=";
+  };
+
+  cargoHash = "sha256-e2QZnwv8Wl4rr+4wCTWhJu9Xq8ZFgJ4iArLc7nRLUuM=";
+
+  nativeBuildInputs = [
+    pkg-config
+    jdk8
+  ];
+
+  buildInputs = [
+    openssl
+    libxkbcommon
+    dbus
+    libxcb
+  ];
+
+  preBuild = ''
+    (
+      cd wrapper
+      rm com/moulberry/pandora/LaunchWrapper.class
+      javac com/moulberry/pandora/LaunchWrapper.java
+      jar cvfm LaunchWrapper.jar manifest.txt com/moulberry/pandora/LaunchWrapper.class
+    )
+  '';
+
+  postInstall = ''
+    install -Dm444 package/flatpak/com.moulberry.PandoraLauncher.desktop $out/share/applications/PandoraLauncher.desktop
+
+    substituteInPlace $out/share/applications/PandoraLauncher.desktop \
+    --replace-fail "Icon=com.moulberry.PandoraLauncher" "Icon=PandoraLauncher"
+
+    for size in 16 32 48 256; do
+      install -Dm444 package/windows_icons/icon_"$size"x"$size".png $out/share/icons/hicolor/"$size"x"$size"/apps/PandoraLauncher.png
+    done
+  '';
+
+  meta = {
+    description = "Modern Minecraft launcher that balances ease-of-use with powerful instance management features";
+    homepage = "https://pandora.moulberry.com/";
+    changelog = "https://github.com/Moulberry/PandoraLauncher/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "pandora_launcher";
+    maintainers = [ lib.maintainers.ind-e ];
+    platforms = lib.platforms.linux;
+  };
+})
