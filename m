From: "chansuke" <moonset20@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dockrtui: init at 0.1.3
Date: Wed, 24 Dec 2025 17:59:12 +0000
Message-ID: <473897.patch.99718f89ab28@nixpkgs.nixlore.dev>
In-Reply-To: <473897@nixpkgs.nixlore.dev>
References: <473897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473897/commits/99718f89ab28ba00f53161eb1adc3aa16c10c85c
X-GitHub-Login: chansuke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dockrtui/package.nix | 31 ++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/do/dockrtui/package.nix

diff --git a/pkgs/by-name/do/dockrtui/package.nix b/pkgs/by-name/do/dockrtui/package.nix
new file mode 100644
index 000000000000..4e52993a906c
--- /dev/null
+++ b/pkgs/by-name/do/dockrtui/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "dockrtui";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "LuuNa-JD";
+    repo = "dockrtui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-C0TS3jp3ONsgjXKZYeMM9AeIxT2Moy8gxhFxkguT1I8=";
+  };
+
+  cargoHash = "sha256-8DY4pRWCswsC+wkrAHFic7YTkAT2VMRk8++jpNoQkEs=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast, modern and keyboard-driven terminal dashboard for Docker";
+    homepage = "https://github.com/LuuNa-JD/dockrtui";
+    changelog = "https://github.com/LuuNa-JD/dockrtui/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ chansuke ];
+    mainProgram = "dockrtui";
+  };
+})
