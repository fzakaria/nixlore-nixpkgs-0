From: "Logan Pulley" <logan@pulley.host>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mkwebfont: init at 0.2.0-alpha10
Date: Mon, 21 Jul 2025 05:56:20 +0000
Message-ID: <427063.patch.5b33b54dbb88@nixpkgs.nixlore.dev>
In-Reply-To: <427063@nixpkgs.nixlore.dev>
References: <427063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427063/commits/5b33b54dbb88c2705614dbb75e5a299e8e767bb9
X-GitHub-Login: lpulley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mkwebfont/package.nix | 34 +++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/mk/mkwebfont/package.nix

diff --git a/pkgs/by-name/mk/mkwebfont/package.nix b/pkgs/by-name/mk/mkwebfont/package.nix
new file mode 100644
index 000000000000..23c687d7a54c
--- /dev/null
+++ b/pkgs/by-name/mk/mkwebfont/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  testers,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mkwebfont";
+  version = "0.2.0-alpha10";
+
+  src = fetchFromGitHub {
+    owner = "Lymia";
+    repo = "mkwebfont";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-EN2p8B5bU28p9lRT3uQlwp9DDIskVRvuIFA+M6qPCPY=";
+    fetchSubmodules = true;
+  };
+
+  cargoHash = "sha256-hc1oD3JS4ZJM78SpnRQL65MdG3/y5cByDW0Xa3XXojc=";
+
+  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+
+  meta = {
+    description = "Simple tool for turning .ttf/.otf files into webfonts";
+    mainProgram = "mkwebfont";
+    homepage = "https://github.com/Lymia/mkwebfont";
+    changelog = "https://github.com/Lymia/mkwebfont/blob/${finalAttrs.src.rev}/RELEASES.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      lpulley
+    ];
+  };
+})
