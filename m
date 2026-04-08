From: "Mirza Arnaut" <mirza.arnaut45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apfel-llm: init at 1.0.5
Date: Wed, 08 Apr 2026 21:58:21 +0000
Message-ID: <508084.patch.efb2bfafc54f@nixpkgs.nixlore.dev>
In-Reply-To: <508084@nixpkgs.nixlore.dev>
References: <508084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508084/commits/efb2bfafc54fb6db67e3a49e8cd5e638ee57e20a
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package enables to run apples foundation models locally on your
MacOS device!
Since it requires swift 6.3.0 to build and nixpkgs provides only 5.10.1,
I opted to package the release output.
Autoupdates and version check are enabled!
---
 pkgs/by-name/ap/apfel-llm/package.nix | 53 +++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ap/apfel-llm/package.nix

diff --git a/pkgs/by-name/ap/apfel-llm/package.nix b/pkgs/by-name/ap/apfel-llm/package.nix
new file mode 100644
index 000000000000..17429d03f1c6
--- /dev/null
+++ b/pkgs/by-name/ap/apfel-llm/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "apfel-llm";
+  version = "1.0.5";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  # Building from source requires swift 6.3.0 while nixpkgs only has 5.10.1
+  src = fetchurl {
+    url = "https://github.com/Arthur-Ficial/apfel/releases/download/v${finalAttrs.version}/apfel-${finalAttrs.version}-arm64-macos.tar.gz";
+    hash = "sha256-etEOYkYVPm08SRE3nuKcDigS7lCkUUgMacOl/sLv/1A=";
+  };
+
+  sourceRoot = ".";
+
+  dontBuild = true;
+  dontConfigure = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp apfel $out/bin/
+    chmod +x $out/bin/apfel
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Local Apple Intelligence LLM CLI and server";
+    homepage = "https://github.com/Arthur-Ficial/apfel";
+    changelog = "https://github.com/Arthur-Ficial/apfel/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = [ "aarch64-darwin" ];
+    mainProgram = "apfel";
+    sourceProvenance = [
+      lib.sourceTypes.binaryNativeCode
+    ];
+  };
+})
