From: "Jasper Chan" <jasperchan515@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprcap: init at 1.5.1
Date: Fri, 10 Apr 2026 20:04:27 +0000
Message-ID: <508733.patch.7affadfc36ff@nixpkgs.nixlore.dev>
In-Reply-To: <508733@nixpkgs.nixlore.dev>
References: <508733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508733/commits/7affadfc36ff1dac15558a3d89d2f9509e4d8b7b
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/hy/hyprcap/package.nix | 97 +++++++++++++++++++++++++++++
 1 file changed, 97 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprcap/package.nix

diff --git a/pkgs/by-name/hy/hyprcap/package.nix b/pkgs/by-name/hy/hyprcap/package.nix
new file mode 100644
index 000000000000..eb1208a083a9
--- /dev/null
+++ b/pkgs/by-name/hy/hyprcap/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  grim,
+  hyprland,
+  hyprpicker,
+  libnotify,
+  jq,
+  slurp,
+  wf-recorder,
+  wl-clipboard,
+  fuzzel,
+  nix-update-script,
+  with-clipboard ? true,
+  with-hyprpicker ? true,
+  with-libnotify ? true,
+  menu ? fuzzel,
+}:
+let
+  menucmd = {
+    dmenu = "dmenu";
+    rofi = "rofi -dmenu";
+    fuzzel = "fuzzel -d";
+    wofi = "wofi --dmenu";
+    bemenu = "bemenu";
+    tofi = "tofi";
+    wmenu = "wmenu";
+    walker = "walker --dmenu";
+  };
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  strictDeps = true;
+  pname = "hyprcap";
+  version = "1.5.1";
+
+  src = fetchFromGitHub {
+    owner = "alonso-herreros";
+    repo = "hyprcap";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qTlv4hRy9CvB+ZkNxXuxtLjDHsjiyjjooUlDFxwqQOc";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildInputs = [
+    grim
+    hyprland
+    jq
+    slurp
+    wf-recorder
+    menu
+  ]
+  ++ lib.optionals with-clipboard [ wl-clipboard ]
+  ++ lib.optionals with-hyprpicker [ hyprpicker ]
+  ++ lib.optionals with-libnotify [ libnotify ];
+
+  postPatch = ''
+    substituteInPlace hyprcap \
+      --replace-fail 'readonly VERSION="DEV"' 'readonly VERSION="${finalAttrs.version}"' \
+      --replace-fail 'readonly DMENU_COMMAND="fuzzel -d"' 'readonly DMENU_COMMAND="${menucmd.${menu.pname}}"'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    install -m755 hyprcap $out/bin/hyprcap
+    wrapProgram $out/bin/hyprcap --prefix PATH : ${lib.makeBinPath finalAttrs.buildInputs}
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Utility to easily capture screenshots and screen recordings on Hyprland";
+    homepage = "https://github.com/alonso-herreros/Hyprcap";
+    changelog = "https://github.com/alonso-herreros/hyprcap/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "hyprcap";
+    maintainers = with lib.maintainers; [
+      gigahawk
+    ];
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+  };
+})
