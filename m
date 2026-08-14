From: "poacher" <poacher@poacher.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] es-de: init at 3.5.0
Date: Fri, 14 Aug 2026 20:50:19 +0000
Message-ID: <552778.patch.628992ba380a@nixpkgs.nixlore.dev>
In-Reply-To: <552778@nixpkgs.nixlore.dev>
References: <552778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552778/commits/628992ba380a8355b1a3668db9ffa7983558bb81
X-GitHub-Login: poach3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/es-de/package.nix | 43 +++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/es/es-de/package.nix

diff --git a/pkgs/by-name/es/es-de/package.nix b/pkgs/by-name/es/es-de/package.nix
new file mode 100644
index 000000000000..9b00a31024ef
--- /dev/null
+++ b/pkgs/by-name/es/es-de/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+  nix-update-script,
+}:
+appimageTools.wrapType2 (finalAttrs: {
+  pname = "es-de";
+  version = "3.5.0";
+
+  src = fetchurl {
+    url = "https://gitlab.com/api/v4/projects/18817634/packages/generic/ES-DE_Stable/${finalAttrs.version}/ES-DE_x64.AppImage";
+    hash = "sha256-q8KZmhI4X4V3W9P5hvqJHHa2nfN5H3wS5MeDzzw2MPU=";
+  };
+
+  extraInstallCommands =
+    let
+      appimageContents = appimageTools.extract {
+        inherit (finalAttrs) pname version src;
+      };
+    in
+    ''
+      install -Dm 444 ${appimageContents}/org.es_de.frontend.desktop -t $out/share/applications
+      cp -r ${appimageContents}/usr/share/icons $out/share
+    '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--url"
+      "https://gitlab.com/api/v4/projects/18817634/repository/archive.tar.gz?sha=HEAD"
+    ];
+  };
+
+  meta = {
+    description = "Frontend for browsing and launching games from your multi-platform collection.";
+    homepage = "https://es-de.org/";
+    license = lib.licenses.mit;
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ poacher ];
+    mainProgram = "es-de";
+  };
+})
