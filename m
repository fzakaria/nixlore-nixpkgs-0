From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] meshtastic-web: init at 2.6.7
Date: Sun, 30 Nov 2025 09:12:41 +0000
Message-ID: <466509.patch.73d9a608e5d3@nixpkgs.nixlore.dev>
In-Reply-To: <466509@nixpkgs.nixlore.dev>
References: <466509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466509/commits/73d9a608e5d3ff6ae4a019fb5b726db085b3db42
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meshtastic-web/package.nix | 41 ++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/me/meshtastic-web/package.nix

diff --git a/pkgs/by-name/me/meshtastic-web/package.nix b/pkgs/by-name/me/meshtastic-web/package.nix
new file mode 100644
index 000000000000..ff09475e3425
--- /dev/null
+++ b/pkgs/by-name/me/meshtastic-web/package.nix
@@ -0,0 +1,41 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "meshtastic-web";
+  version = "2.6.7";
+
+  src = fetchurl {
+    url = "https://github.com/meshtastic/web/releases/download/v${finalAttrs.version}/build.tar";
+    hash = "sha256-o09DYKBIZUOmmN4g3lM1V0kudjq0Wfwn/OqV0ElRRO0=";
+  };
+
+  sourceRoot = ".";
+
+  buildPhase = ''
+    runHook preBuild
+
+    gzip -dr .
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -ar . $out/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Meshtastic Web Client/JS Monorepo";
+    homepage = "https://github.com/meshtastic/web";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+})
