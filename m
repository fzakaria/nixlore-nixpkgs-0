From: "Vitor Pavan" <vipavani@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freelens: init at 1.5.3
Date: Thu, 18 Sep 2025 19:33:29 +0000
Message-ID: <444099.patch.781fdd547b6a@nixpkgs.nixlore.dev>
In-Reply-To: <444099@nixpkgs.nixlore.dev>
References: <444099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444099/commits/781fdd547b6a8f6bd7cd1e6cb0e58bd6737dff9e
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freelens/package.nix | 40 ++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/fr/freelens/package.nix

diff --git a/pkgs/by-name/fr/freelens/package.nix b/pkgs/by-name/fr/freelens/package.nix
new file mode 100644
index 000000000000..b8a0b473e3f6
--- /dev/null
+++ b/pkgs/by-name/fr/freelens/package.nix
@@ -0,0 +1,40 @@
+{
+  appimageTools,
+  fetchurl,
+  makeWrapper,
+  lib,
+}:
+let
+  pname = "freelens";
+  version = "1.5.3";
+
+  src = fetchurl {
+    url = "https://github.com/freelensapp/freelens/releases/download/v${version}/Freelens-${version}-linux-amd64.AppImage";
+    sha256 = "sha256-I6jmMGCkkdZPJoLNGfWhUc5SAjNcRzPJsVckxZ6eeng=";
+  };
+
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
+
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/freelens.desktop -t $out/share/applications
+    install -m 444 -D ${appimageContents}/freelens.png $out/share/icons/hicolor/256x256/apps/freelens.png
+    substituteInPlace $out/share/applications/freelens.desktop --replace-fail 'Exec=AppRun' 'Exec=freelens'
+    wrapProgram $out/bin/freelens --set XDG_CURRENT_DESKTOP GNOME
+  '';
+
+  meta = {
+    description = "Freelens is a free and open-source user interface designed for managing Kubernetes clusters.";
+    homepage = "https://freelensapp.github.io/";
+    changelog = "https://github.com/freelensapp/freelens/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    mainProgram = "freelens";
+    maintainers = with lib.maintainers; [ vitorpavani ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
