From: "Joanes Grandjean" <jo@swissisland.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] octobot-bin: init at 2.1.1
Date: Tue, 07 Apr 2026 09:25:11 +0000
Message-ID: <507545.patch.6388dcb459ba@nixpkgs.nixlore.dev>
In-Reply-To: <507545@nixpkgs.nixlore.dev>
References: <507545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507545/commits/6388dcb459ba97e685b223002fc32f6259aede18
X-GitHub-Login: grandjeanlab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octobot-bin/package.nix | 66 +++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/oc/octobot-bin/package.nix

diff --git a/pkgs/by-name/oc/octobot-bin/package.nix b/pkgs/by-name/oc/octobot-bin/package.nix
new file mode 100644
index 000000000000..0e6b82cb548c
--- /dev/null
+++ b/pkgs/by-name/oc/octobot-bin/package.nix
@@ -0,0 +1,66 @@
+{
+  autoPatchelfHook,
+  fetchurl,
+  lib,
+  openssl,
+  stdenvNoCC,
+  zlib,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "octobot-bin";
+  version = "2.1.1";
+  __structuredAttrs = true;
+
+  src = fetchurl (
+    let
+      platform =
+        {
+          "aarch64-linux" = {
+            arch = "arm64";
+            hash = "sha256-nq87HxM5KRbqwJa06hax6gRsDAmHA7m7HcwTe4uR8gk=";
+          };
+          "x86_64-linux" = {
+            arch = "x64";
+            hash = "sha256-nDXWD1jzJtsFT+W8EAs3k+17s/15ZtgDbNqA2Pe2Ed4=";
+          };
+        }
+        .${stdenvNoCC.hostPlatform.system};
+    in
+    {
+      url = "https://github.com/Drakkar-Software/octobot/releases/download/${finalAttrs.version}/octobot_linux_${platform.arch}";
+      inherit (platform) hash;
+    }
+  );
+
+  dontUnpack = true;
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  buildInputs = [
+    openssl
+    zlib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -D $src $out/bin/${finalAttrs.meta.mainProgram}
+    runHook postInstall
+  '';
+
+  meta = {
+    changelog = "https://github.com/Drakkar-Software/OctoBot/blob/${finalAttrs.version}/CHANGELOG.md";
+    description = "Octobot is a powerful open-source cryptocurrency trading robot.";
+    homepage = "https://www.octobot.cloud";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "octobot";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ grandjeanlab ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
