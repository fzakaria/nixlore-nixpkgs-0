From: =?utf-8?q?Julio_Corbal=C3=A1n_Moreno?= <jcorbalan@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] notion-appimage: init at version 4.23.0
Date: Tue, 11 Nov 2025 20:53:41 +0000
Message-ID: <460767.patch.40070fe41901@nixpkgs.nixlore.dev>
In-Reply-To: <460767@nixpkgs.nixlore.dev>
References: <460767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460767/commits/40070fe41901d31647a52e4f939369a7582c1a87
X-GitHub-Login: jcorbalanm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wraps a Notion AppImage found in: github.com/jcorbalanm/notion-appimage. Motivation: Lack of NixOS package for Notion. Link to release notes.
---
 pkgs/by-name/no/notion-appimage/package.nix | 33 +++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/no/notion-appimage/package.nix

diff --git a/pkgs/by-name/no/notion-appimage/package.nix b/pkgs/by-name/no/notion-appimage/package.nix
new file mode 100644
index 000000000000..1b68515a0d40
--- /dev/null
+++ b/pkgs/by-name/no/notion-appimage/package.nix
@@ -0,0 +1,33 @@
+{
+  appimageTools,
+  fetchurl,
+  lib,
+  nix-update-script,
+}:
+let
+  pname = "notion-appimage";
+  version = "4.23.0";
+
+  src = fetchurl {
+    url = "https://github.com/jcorbalanm/notion-appimage/releases/download/${version}/Notion-${version}-x86_64.AppImage";
+    hash = "sha256-IMijh723HBrkGgrfVwzaDp/aPx3qTpG1WJI55ZSashs=";
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+  meta = {
+    mainProgram = "notion-appimage";
+    description = "App to write, plan, collaborate, and get organised (AppImage version)";
+    homepage = "https://www.notion.so/";
+    downloadPage = "https://github.com/jcorbalanm/notion-appimage/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ jcorbalan ];
+    platforms = [
+      "x86_64-linux"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
