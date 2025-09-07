From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] home-assistant-custom-lovelace-modules.meshcore-card: init at 0.3.5
Date: Sun, 07 Sep 2025 12:20:18 +0000
Message-ID: <440915.patch.3305b20bc873@nixpkgs.nixlore.dev>
In-Reply-To: <440915@nixpkgs.nixlore.dev>
References: <440915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440915/commits/3305b20bc873489801ace3c6a81b502cb2419aae
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../meshcore-card/package.nix                 | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/meshcore-card/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/meshcore-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/meshcore-card/package.nix
new file mode 100644
index 000000000000..fab17e122838
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/meshcore-card/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "meshcore-card";
+  version = "0.3.5";
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "jpettitt";
+    repo = "meshcore-card";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XfqtCGSDrfkNIqWuH8Y8DLacJf9x7iaZXDiKDWdqzhw=";
+  };
+
+  npmDepsHash = "sha256-KgG6PGSGw9zCOPboZjo/gpAs2OwLg3LRl3rqenIvTG8=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp dist/${finalAttrs.pname}.js $out/
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "MeshCore Lovelace card for Home Assistant";
+    homepage = "https://github.com/jpettitt/meshcore-card";
+    changelog = "https://github.com/jpettitt/meshcore-card/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+})
