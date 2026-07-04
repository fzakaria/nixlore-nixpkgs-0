From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cockpit-dockermanager: init at 1.0.8.2
Date: Sat, 04 Jul 2026 13:17:20 +0000
Message-ID: <538370.patch.103e949280de@nixpkgs.nixlore.dev>
In-Reply-To: <538370@nixpkgs.nixlore.dev>
References: <538370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538370/commits/103e949280de849d33c6332801b10b4f8e3e4e96
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../co/cockpit-dockermanager/package.nix      | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/co/cockpit-dockermanager/package.nix

diff --git a/pkgs/by-name/co/cockpit-dockermanager/package.nix b/pkgs/by-name/co/cockpit-dockermanager/package.nix
new file mode 100644
index 000000000000..3e31a28c3b42
--- /dev/null
+++ b/pkgs/by-name/co/cockpit-dockermanager/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "cockpit-dockermanager";
+  version = "1.0.8.2";
+
+  src = fetchFromGitHub {
+    owner = "chrisjbawden";
+    repo = "cockpit-dockermanager";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NYRLlS9mk1OOlpX3L8ezl6Cvn2kP9+8YDLzuCb54pso=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/cockpit
+    cp -r $src/dockermanager $out/share/cockpit
+
+    runHook postInstall
+  '';
+
+  passthru.cockpitPath = [ ];
+
+  meta = {
+    description = "Cockpit plugin for managing docker containers";
+    homepage = "https://chrisjbawden.github.io/cockpit-dockermanager/";
+    changelog = "https://chrisjbawden.github.io/cockpit-dockermanager/";
+    maintainers = [ lib.maintainers.EpicEric ];
+    platforms = lib.platforms.linux;
+    license = [ lib.licenses.mit ];
+  };
+})
