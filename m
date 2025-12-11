From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hurrycurry-client: init at 3.0.1
Date: Thu, 11 Dec 2025 09:13:00 +0000
Message-ID: <469843.patch.f3328632ef81@nixpkgs.nixlore.dev>
In-Reply-To: <469843@nixpkgs.nixlore.dev>
References: <469843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469843/commits/f3328632ef81ce7c5ee9086aad4a481026cd7cb4
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hurrycurry-client/package.nix | 65 +++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/hu/hurrycurry-client/package.nix

diff --git a/pkgs/by-name/hu/hurrycurry-client/package.nix b/pkgs/by-name/hu/hurrycurry-client/package.nix
new file mode 100644
index 000000000000..50db70fe73a0
--- /dev/null
+++ b/pkgs/by-name/hu/hurrycurry-client/package.nix
@@ -0,0 +1,65 @@
+{
+  stdenv,
+  hurrycurry-server,
+  godot_4_5,
+  ffmpeg,
+  writableTmpDirAsHomeHook,
+  copyDesktopItems,
+  makeDesktopItem,
+}:
+
+stdenv.mkDerivation {
+  pname = "hurrycurry-client";
+  inherit (hurrycurry-server) version src;
+
+  nativeBuildInputs = [
+    godot_4_5
+    ffmpeg
+    writableTmpDirAsHomeHook
+    copyDesktopItems
+  ];
+
+  postPatch = ''
+    patchShebangs --build data/recipes/anticurry.sed
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    ln -s "${godot_4_5.export-template}" $HOME/.local
+
+    make all_client
+    pushd client
+      mkdir -p build
+      godot4 --headless --export-release "${stdenv.hostPlatform.config}" ./build/hurrycurry
+    popd
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 client/build/hurrycurry -t $out/bin
+    install -Dm644 client/icons/main.png $out/share/icons/hicolor/1024x1024/apps/hurrycurry.png
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      type = "Application";
+      name = "hurrycurry";
+      exec = "hurrycurry";
+      icon = "hurrycurry";
+      terminal = false;
+      comment = "Cooperative 3D multiplayer game about cooking";
+      desktopName = "Hurry Curry!";
+      categories = [ "Game" ];
+    })
+  ];
+
+  meta = hurrycurry-server.meta // {
+    mainProgram = "hurrycurry";
+  };
+}
