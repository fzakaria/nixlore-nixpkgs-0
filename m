From: "RemuSalminen" <remumooses.salminen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] karedi: init at 1.8.0
Date: Sun, 26 Apr 2026 22:19:12 +0000
Message-ID: <513801.patch.17bfba7de5e2@nixpkgs.nixlore.dev>
In-Reply-To: <513801@nixpkgs.nixlore.dev>
References: <513801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513801/commits/17bfba7de5e2135fb54bc0e585fe77085add70d9
X-GitHub-Login: RemuSalminen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karedi/package.nix | 89 ++++++++++++++++++++++++++++++
 1 file changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/ka/karedi/package.nix

diff --git a/pkgs/by-name/ka/karedi/package.nix b/pkgs/by-name/ka/karedi/package.nix
new file mode 100644
index 000000000000..21bc0ebc1fd8
--- /dev/null
+++ b/pkgs/by-name/ka/karedi/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  maven,
+  fetchFromGitHub,
+  jdk17,
+  makeWrapper,
+  makeDesktopItem,
+  libxxf86vm,
+  libxtst,
+  libGL,
+  openjfx17,
+  gtk3,
+  wrapGAppsHook3,
+  glib,
+  mesa,
+}:
+
+maven.buildMavenPackage rec {
+  pname = "karedi";
+  version = "1.8.0";
+
+  src = fetchFromGitHub {
+    owner = "Nianna";
+    repo = "Karedi";
+    tag = "v${version}";
+    hash = "sha256-iXWYUOR+9fJGDWzsYOLXQSc7f2n7n0i34pQO5T6nx6w=";
+  };
+
+  mvnHash = "sha256-TJurbsbsslo6rSzVeuHWuewhxzN8F99/EsrsArTKoKE=";
+  mvnJdk = jdk17;
+
+  nativeBuildInputs = [
+    jdk17
+    makeWrapper
+    wrapGAppsHook3
+  ];
+  buildInputs = [
+    libxxf86vm
+    libxtst
+    libGL
+    openjfx17
+    gtk3
+    glib
+    mesa
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/karedi
+    install -Dm644 target/dist/Karedi-${version}.jar $out/share/karedi
+
+    makeWrapper ${jdk17}/bin/java $out/bin/karedi \
+      --add-flags "-jar $out/share/karedi/Karedi-${version}.jar" \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          libxxf86vm
+          libxtst
+          libGL
+          gtk3
+          glib
+          mesa
+        ]
+      }"
+
+    ln -s "$desktopItem/share/applications" "$out/share/"
+
+    runHook postInstall
+  '';
+
+  desktopItem = makeDesktopItem {
+    name = pname;
+    desktopName = "Karedi";
+    exec = "karedi";
+    icon = "${src}/src/main/resources/icon/icon.png";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Multi-platform graphical editor & creator for UltraStar songs";
+    homepage = "https://github.com/Nianna/Karedi";
+    license = with lib.licenses; [ gpl3 ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ mooses ];
+    mainProgram = "karedi";
+  };
+}
