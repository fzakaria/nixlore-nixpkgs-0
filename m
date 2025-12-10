From: "Overloader" <overloader@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] flow-state: init at 1.0.3
Date: Wed, 10 Dec 2025 00:54:40 +0000
Message-ID: <469452.patch.d401a45c22d1@nixpkgs.nixlore.dev>
In-Reply-To: <469452@nixpkgs.nixlore.dev>
References: <469452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469452/commits/d401a45c22d14d487593959647057e40b96a96cc
X-GitHub-Login: lafoush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6fb516bb8dbab9f958f163d82a3c641a3b5c0907)
---
 pkgs/by-name/fl/flow-state/package.nix | 28 ++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/fl/flow-state/package.nix

diff --git a/pkgs/by-name/fl/flow-state/package.nix b/pkgs/by-name/fl/flow-state/package.nix
new file mode 100644
index 000000000000..25e5d59ed8db
--- /dev/null
+++ b/pkgs/by-name/fl/flow-state/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "flow_state";
+  version = "1.0.3";
+
+  src = fetchFromGitHub {
+    owner = "Stan-breaks";
+    repo = "flow_state";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7j8W370lr/QaLL+T7N/2SlcrPe+dTW5zlNPL7+U/Vog=";
+  };
+
+  cargoHash = "sha256-IY4Kd43zLIGRjQbkeZddl6ayRv997HuSKV1DKI8Z6BY=";
+
+  meta = {
+    description = "Terminal-based habit tracker designed for neurodivergent users";
+    mainProgram = "flow_state";
+    homepage = "https://github.com/Stan-breaks/flow_state";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      overloader
+    ];
+  };
+})
