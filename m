From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] davit: init at 0.1.13
Date: Sun, 12 Jul 2026 17:53:14 +0000
Message-ID: <541125.patch.6f36966e47ed@nixpkgs.nixlore.dev>
In-Reply-To: <541125@nixpkgs.nixlore.dev>
References: <541125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541125/commits/6f36966e47edba11ce8a4e307746667a8665d84e
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/davit/package.nix | 50 +++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/da/davit/package.nix

diff --git a/pkgs/by-name/da/davit/package.nix b/pkgs/by-name/da/davit/package.nix
new file mode 100644
index 000000000000..4a039c7a4264
--- /dev/null
+++ b/pkgs/by-name/da/davit/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  unzip,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "davit";
+  version = "0.1.13";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://github.com/wouterdebie/davit/releases/download/v${finalAttrs.version}/Davit-${finalAttrs.version}.zip";
+    hash = "sha256-x3OjT+h/dB232gw8UW1iklrjNACEi22MtyJCU8eciks=";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [
+    makeWrapper
+    unzip
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r Davit.app $out/Applications/
+    makeWrapper $out/Applications/Davit.app/Contents/MacOS/Davit $out/bin/davit
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Native macOS UI for Apple's container platform";
+    homepage = "https://github.com/wouterdebie/davit";
+    changelog = "https://github.com/wouterdebie/davit/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Br1ght0ne ];
+    platforms = lib.platforms.darwin;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    mainProgram = "davit";
+  };
+})
