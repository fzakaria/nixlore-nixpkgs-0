From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gyazo: init at 1.3.2
Date: Fri, 26 Sep 2025 19:59:21 +0000
Message-ID: <446438.patch.d5add3340a57@nixpkgs.nixlore.dev>
In-Reply-To: <446438@nixpkgs.nixlore.dev>
References: <446438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446438/commits/d5add3340a578601d097bd8f5a9c98eb384070d5
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gy/gyazo/package.nix | 76 +++++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/gy/gyazo/package.nix

diff --git a/pkgs/by-name/gy/gyazo/package.nix b/pkgs/by-name/gy/gyazo/package.nix
new file mode 100644
index 000000000000..c269b2cbf765
--- /dev/null
+++ b/pkgs/by-name/gy/gyazo/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenvNoCC,
+  coreutils,
+  fetchFromGitHub,
+  gnugrep,
+  gnused,
+  imagemagick,
+  makeWrapper,
+  nix-update-script,
+  procps,
+  ruby,
+  which,
+  xclip,
+  xdg-utils,
+  xdotool,
+  xorg,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "gyazo";
+  version = "1.3.2";
+
+  src = fetchFromGitHub {
+    owner = "gyazo";
+    repo = "Gyazo-for-Linux";
+    tag = finalAttrs.version;
+    hash = "sha256-MW1w/XYleG29vm51F2ObiuoJUL0RhQ/kVSgtFdKP8IM=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ ruby ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 src/gyazo.rb $out/bin/gyazo
+    install -Dm644 src/gyazo.desktop -t $out/share/applications
+    install -Dm644 icons/gyazo.png -t $out/share/pixmaps
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/gyazo \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          gnugrep
+          gnused
+          imagemagick
+          procps
+          which
+          xclip
+          xdg-utils
+          xdotool
+          xorg.xprop
+          xorg.xwininfo
+        ]
+      }
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Gyazo screenshot uploader for Linux";
+    homepage = "https://github.com/gyazo/Gyazo-for-Linux";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "gyazo";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ Zaczero ];
+  };
+})
