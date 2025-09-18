From: "Vitor Pavan" <vipavani@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] add freelens package definition for AppImage support
Date: Thu, 18 Sep 2025 12:07:23 +0000
Message-ID: <444011.patch.b7009036dd62@nixpkgs.nixlore.dev>
In-Reply-To: <444011@nixpkgs.nixlore.dev>
References: <444011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444011/commits/b7009036dd6241f5b16a0ba17a1d2f8fb842445b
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
index 000000000000..a118e277a5f2
--- /dev/null
+++ b/pkgs/by-name/fr/freelens/package.nix
@@ -0,0 +1,40 @@
+{
+  appimageTools,
+  fetchurl,
+  makeWrapper,
+  lib,
+}: let
+  pname = "freelens";
+  version = "1.5.3";
+
+  src = fetchurl {
+    url = "https://github.com/freelensapp/freelens/releases/download/v${version}/Freelens-${version}-linux-amd64.AppImage";
+    sha256 = "sha256-I6jmMGCkkdZPJoLNGfWhUc5SAjNcRzPJsVckxZ6eeng=";
+  };
+
+  appimageContents = appimageTools.extractType2 { inherit  pname version src; };
+    
+in
+  appimageTools.wrapType2 {
+    inherit pname version src;
+
+    nativeBuildInputs = [makeWrapper];
+
+    extraInstallCommands = ''
+      install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
+      install -m 444 -D ${appimageContents}/${pname}.png $out/share/icons/hicolor/256x256/apps/${pname}.png
+      substituteInPlace $out/share/applications/${pname}.desktop --replace-fail 'Exec=AppRun' 'Exec=${pname}'
+      wrapProgram $out/bin/${pname} --set XDG_CURRENT_DESKTOP GNOME
+    '';
+
+    meta = {
+      description = "Freelens is a free and open-source user interface designed for managing Kubernetes clusters.";
+      homepage = "https://freelensapp.github.io/";
+      changelog = "https://github.com/freelensapp/freelens/releases/tag/v${version}";
+      license = lib.licenses.mit;
+      mainProgram = "freelens";
+      maintainers = with lib.maintainers; [ vitorpavani ];
+      platforms = [ "x86_64-linux" ];
+
+    };
+  }
\ No newline at end of file
