From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bentopdf: init at 1.11.2
Date: Mon, 26 Jan 2026 21:48:55 +0000
Message-ID: <484169.patch.b7080b2dcace@nixpkgs.nixlore.dev>
In-Reply-To: <484169@nixpkgs.nixlore.dev>
References: <484169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484169/commits/b7080b2dcacef571a7853b80636787fdfb8de747
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bentopdf/package.nix | 49 ++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/be/bentopdf/package.nix

diff --git a/pkgs/by-name/be/bentopdf/package.nix b/pkgs/by-name/be/bentopdf/package.nix
new file mode 100644
index 000000000000..42c985ccf613
--- /dev/null
+++ b/pkgs/by-name/be/bentopdf/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  simpleMode ? true,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "bentopdf";
+  # We intentionally don't update the version, due to:
+  # https://github.com/NixOS/nixpkgs/issues/484067
+  # nixpkgs-update: no auto update
+  version = "1.11.2";
+
+  src = fetchFromGitHub {
+    owner = "alam00000";
+    repo = "bentopdf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-br4My0Q4zoA+ZIrXM4o4oQjZ7IpSdwg+iKiAUdc2B/s=";
+  };
+  npmDepsHash = "sha256-UNNNYO7e7qdumI0/ka2ieFZzKURPl1V3981vHCPcVfY=";
+
+  npmBuildFlags = [
+    "--"
+    "--mode"
+    "production"
+  ];
+
+  env.SIMPLE_MODE = lib.boolToString simpleMode;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r dist/* $out/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Privacy-first PDF toolkit";
+    homepage = "https://bentopdf.com";
+    changelog = "https://github.com/alam00000/bentopdf/releases";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [
+      charludo
+      stunkymonkey
+    ];
+  };
+})
