From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.valetudo-icons: add to easily load icons with declarative lovelace
Date: Sat, 17 Oct 2026 23:49:22 +0000
Message-ID: <575441.patch.e4b9079cd4d4@nixpkgs.nixlore.dev>
In-Reply-To: <575441@nixpkgs.nixlore.dev>
References: <575441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575441/commits/e4b9079cd4d4cb8c5a0162c9bd622ed9187568f4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../valetudo-icons/package.nix                | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/valetudo-icons/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/valetudo-icons/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/valetudo-icons/package.nix
new file mode 100644
index 000000000000..9eb783188a92
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/valetudo-icons/package.nix
@@ -0,0 +1,24 @@
+{
+  home-assistant-custom-components,
+  stdenv,
+}:
+
+stdenv.mkDerivation {
+  inherit (home-assistant-custom-components.valetudo)
+    pname
+    version
+    src
+    meta
+    ;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp custom_components/valetudo/res/icons.js $out/valetudo-icons.js
+
+    runHook postInstall
+  '';
+
+  passthru.entrypoint = "valetudo-icons.js";
+}
