From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant-custom-lovelace-modules.flightradar24: init
Date: Sat, 10 Oct 2026 21:41:26 +0000
Message-ID: <572609.patch.8915bfc25bb6@nixpkgs.nixlore.dev>
In-Reply-To: <572609@nixpkgs.nixlore.dev>
References: <572609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572609/commits/8915bfc25bb665bdcc4f984d88085cc71887b6e0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flightradar24/package.nix                 | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/flightradar24/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/flightradar24/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/flightradar24/package.nix
new file mode 100644
index 000000000000..e69868b7031b
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/flightradar24/package.nix
@@ -0,0 +1,24 @@
+{
+  home-assistant-custom-components,
+  stdenv,
+}:
+
+stdenv.mkDerivation {
+  inherit (home-assistant-custom-components.flightradar24)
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
+    cp custom_components/flightradar24/frontend/flightradar24-card.js $out/
+
+    runHook postInstall
+  '';
+
+  passthru.entrypoint = "flightradar24-card.js";
+}
