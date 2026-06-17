From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tala: init at 0.4.3
Date: Wed, 17 Jun 2026 13:12:09 +0000
Message-ID: <532664.patch.166bbc8407de@nixpkgs.nixlore.dev>
In-Reply-To: <532664@nixpkgs.nixlore.dev>
References: <532664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532664/commits/166bbc8407de1291605eebfa92d99d9fa5ae3807
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tala/package.nix | 79 ++++++++++++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/ta/tala/package.nix

diff --git a/pkgs/by-name/ta/tala/package.nix b/pkgs/by-name/ta/tala/package.nix
new file mode 100644
index 000000000000..ccb35d7575bb
--- /dev/null
+++ b/pkgs/by-name/ta/tala/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  installShellFiles,
+  autoPatchelfHook,
+  testers,
+  tala,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "tala";
+  version = "0.4.3";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src =
+    {
+      x86_64-linux = fetchurl {
+        url = "https://github.com/terrastruct/TALA/releases/download/v${finalAttrs.version}/tala-v${finalAttrs.version}-linux-amd64.tar.gz";
+        hash = "sha256-xc3ZVjK+dgyFRvMNhg7jWGmBgESPggl6WZB4NzclCiY=";
+      };
+      aarch64-linux = fetchurl {
+        url = "https://github.com/terrastruct/TALA/releases/download/v${finalAttrs.version}/tala-v${finalAttrs.version}-linux-arm64.tar.gz";
+        hash = "sha256-Jo4ABZJIakGHQDgiM+uh08qnlAH1LjRGlhRdgvr3iU0=";
+      };
+      x86_64-darwin = fetchurl {
+        url = "https://github.com/terrastruct/TALA/releases/download/v${finalAttrs.version}/tala-v${finalAttrs.version}-macos-amd64.tar.gz";
+        hash = "sha256-IUUxkZXl5rZjlF02SSjo4Jh/jZa6zpo0wCY5fdX4LMg=";
+      };
+      aarch64-darwin = fetchurl {
+        url = "https://github.com/terrastruct/TALA/releases/download/v${finalAttrs.version}/tala-v${finalAttrs.version}-macos-arm64.tar.gz";
+        hash = "sha256-4dYb0jrSpwtG+tIypHFo/IK10hz+VydOAotgm5hdAiY=";
+      };
+    }
+    .${stdenvNoCC.hostPlatform.system};
+
+  nativeBuildInputs = [
+    installShellFiles
+  ]
+  ++ lib.optional stdenvNoCC.hostPlatform.isLinux autoPatchelfHook;
+
+  dontBuild = true;
+  dontStrip = stdenvNoCC.hostPlatform.isDarwin;
+
+  unpackPhase = ''
+    tar xf $src --strip-components=1 --exclude='._*'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 bin/d2plugin-tala -t $out/bin/
+    installManPage man/d2plugin-tala.1 man/tala.1
+
+    runHook postInstall
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = tala;
+    version = "v${finalAttrs.version}";
+  };
+
+  meta = {
+    description = "Proprietary layout engine plugin for D2";
+    homepage = "https://d2lang.com/tour/tala/";
+    changelog = "https://github.com/terrastruct/TALA/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ kashw2 ];
+    mainProgram = "d2plugin-tala";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+  };
+})
