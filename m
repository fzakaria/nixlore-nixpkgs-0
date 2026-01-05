From: "Rhydian Jenkins" <rhydz@mens.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stoplight-studio: init at 2.10.0
Date: Mon, 05 Jan 2026 16:55:17 +0000
Message-ID: <477211.patch.99c53cfcc105@nixpkgs.nixlore.dev>
In-Reply-To: <477211@nixpkgs.nixlore.dev>
References: <477211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477211/commits/99c53cfcc1052325b33a30f88e822ca024a8f91f
X-GitHub-Login: RhydianJenkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stoplight-studio/package.nix | 35 ++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/st/stoplight-studio/package.nix

diff --git a/pkgs/by-name/st/stoplight-studio/package.nix b/pkgs/by-name/st/stoplight-studio/package.nix
new file mode 100644
index 000000000000..e5a98c90053b
--- /dev/null
+++ b/pkgs/by-name/st/stoplight-studio/package.nix
@@ -0,0 +1,35 @@
+{
+  appimageTools,
+  fetchurl,
+  lib,
+  stdenv,
+}:
+let
+  pname = "stoplight-studio";
+  version = "2.10.0-stable";
+
+  src = fetchurl {
+    url = "https://github.com/stoplightio/studio/releases/download/v${version}.9587.git-0533c10/stoplight-studio-linux-x86_64.AppImage";
+    sha256 = "11d58q010rmvnp0jf3c975krhfr4d10rwhnd2l4np923xnq2h9d4";
+  };
+
+  appimageContents = appimageTools.extract { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
+    install -m 444 -D ${appimageContents}/${pname}.png $out/share/icons/hicolor/512x512/apps/${pname}.png
+    substituteInPlace $out/share/applications/${pname}.desktop --replace-fail 'Exec=AppRun' 'Exec=${pname}'
+  '';
+
+  meta = {
+    description = "Stoplight Studio – OpenAPI (OAS) visual editor";
+    homepage = "https://stoplight.io/studio/";
+    license = lib.licenses.unfreeRedistributable;
+    mainProgram = "stoplight-studio";
+    maintainers = with lib.maintainers; [ rhydianjenkins ];
+    platforms = lib.platforms.linux;
+  };
+}
