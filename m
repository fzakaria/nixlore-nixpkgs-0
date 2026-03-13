From: "Mateusz Kubica" <mateusz.kubica@wavephotonics.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] siomon: init at 0.2.1
Date: Fri, 13 Mar 2026 12:45:34 +0000
Message-ID: <499549.patch.52ac79fb1e34@nixpkgs.nixlore.dev>
In-Reply-To: <499549@nixpkgs.nixlore.dev>
References: <499549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499549/commits/52ac79fb1e34a12b4b3b929759537356fc2ae0d1
X-GitHub-Login: sheevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/siomon/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/si/siomon/package.nix

diff --git a/pkgs/by-name/si/siomon/package.nix b/pkgs/by-name/si/siomon/package.nix
new file mode 100644
index 000000000000..cefdec1c5169
--- /dev/null
+++ b/pkgs/by-name/si/siomon/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "siomon";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "level1techs";
+    repo = "siomon";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-wNpvQ+U+QKPww6IqLhvhU8+g5PGBxHe1nV2XjACIrWA=";
+  };
+
+  cargoHash = "sha256-mvazC096lhQJ8X5X1tVk0kl5uFWHWuxmzJq3oRNzTKY=";
+
+  meta = {
+    description = "Hardware information and real-time sensor monitoring tool for Linux";
+    homepage = "https://github.com/level1techs/siomon";
+    changelog = "https://github.com/level1techs/siomon/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ sheevy ];
+    mainProgram = "sio";
+  };
+})
