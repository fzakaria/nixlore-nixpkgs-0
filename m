From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ting: init at 0.1.0
Date: Fri, 01 Aug 2025 13:50:34 +0000
Message-ID: <430130.patch.9af1f69529de@nixpkgs.nixlore.dev>
In-Reply-To: <430130@nixpkgs.nixlore.dev>
References: <430130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430130/commits/9af1f69529dec2c6f9774f02a2f50662808591e3
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/ting/package.nix | 38 ++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ti/ting/package.nix

diff --git a/pkgs/by-name/ti/ting/package.nix b/pkgs/by-name/ti/ting/package.nix
new file mode 100644
index 000000000000..189320e4a6e2
--- /dev/null
+++ b/pkgs/by-name/ti/ting/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  alsa-lib,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ting";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "dhth";
+    repo = "ting";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-k6TJ9/YtsjNNYPj8YUGCfaQaVwXHoUQG4muOvrkN34A=";
+  };
+
+  cargoHash = "sha256-yDSOXvRRBIDYhggj1SwAHxI3jv+xAs2LTUmUqPxCk00=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ alsa-lib ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Audio feedback on the command line";
+    homepage = "https://github.com/dhth/ting";
+    changelog = "https://github.com/dhth/ting/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "ting";
+    platforms = lib.platforms.linux;
+  };
+})
