From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notchbar: init at 0.0.3.2
Date: Fri, 07 Nov 2025 21:06:54 +0000
Message-ID: <459570.patch.314ee497333d@nixpkgs.nixlore.dev>
In-Reply-To: <459570@nixpkgs.nixlore.dev>
References: <459570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459570/commits/314ee497333dc782ebe0cf71666f10a857c1c1c6
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notchbar/package.nix | 41 ++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/no/notchbar/package.nix

diff --git a/pkgs/by-name/no/notchbar/package.nix b/pkgs/by-name/no/notchbar/package.nix
new file mode 100644
index 000000000000..5e8ec0b82708
--- /dev/null
+++ b/pkgs/by-name/no/notchbar/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "notchbar";
+  version = "0.0.3.2";
+
+  src = fetchzip {
+    url = "https://github.com/navtoj/NotchBar/releases/download/${finalAttrs.version}/NotchBar.zip";
+    hash = "sha256-Z/wFSqhL/QFRWbGlrSxJwLEZNtl+N7gcu7BkRgZ95MQ=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications/NotchBar.app $out/bin
+    cp -r . $out/Applications/NotchBar.app
+    ln -s $out/Applications/NotchBar.app/Contents/MacOS/${finalAttrs.meta.mainProgram} $out/bin
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Utilize the empty space around the notch";
+    homepage = "https://github.com/navtoj/NotchBar";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "NotchBar";
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = lib.platforms.darwin;
+  };
+})
