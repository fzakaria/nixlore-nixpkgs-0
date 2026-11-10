From: =?utf-8?q?Hanu=C5=A1_Valenta?= <hanus.valenta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] injectd: init at 1.0.1
Date: Tue, 10 Nov 2026 21:24:30 +0000
Message-ID: <586414.patch.87583cf2ab22@nixpkgs.nixlore.dev>
In-Reply-To: <586414@nixpkgs.nixlore.dev>
References: <586414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586414/commits/87583cf2ab228254b9232d388c48fcfccc6cacb5
X-GitHub-Login: b6d5b38e0d7ae6bd0d951815cd92df43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Luni/Gemma-4-31B-Heretic
---
 pkgs/by-name/in/injectd/package.nix | 32 +++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/in/injectd/package.nix

diff --git a/pkgs/by-name/in/injectd/package.nix b/pkgs/by-name/in/injectd/package.nix
new file mode 100644
index 000000000000..8a2f8cb68ce6
--- /dev/null
+++ b/pkgs/by-name/in/injectd/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "injectd";
+  version = "1.0.1";
+
+  src = fetchFromCodeberg {
+    owner = "b6d5b38e0d7ae6bd0d951815cd92df43";
+    repo = "injectd";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mBnMTiak0dyD9nWwjvbNFm18K2KqWcbonOd2Vl/3g2E=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    description = "Tool to inject custom boot messages into the console";
+    homepage = "https://codeberg.org/b6d5b38e0d7ae6bd0d951815cd92df43/injectd";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ b6d5b38e0d7ae6bd0d951815cd92df43 ];
+    mainProgram = "injectd";
+    platforms = lib.platforms.linux;
+  };
+})
