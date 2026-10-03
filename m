From: "Tomkoid" <tomkoid@tomkoid.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yadal: init at 0.4.0
Date: Sat, 03 Oct 2026 16:18:11 +0000
Message-ID: <569884.patch.44ef0d9da93d@nixpkgs.nixlore.dev>
In-Reply-To: <569884@nixpkgs.nixlore.dev>
References: <569884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569884/commits/44ef0d9da93d655c5ac13bb69d4980ce36195f72
X-GitHub-Login: tomkoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yadal/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/ya/yadal/package.nix

diff --git a/pkgs/by-name/ya/yadal/package.nix b/pkgs/by-name/ya/yadal/package.nix
new file mode 100644
index 000000000000..59f6e9949eec
--- /dev/null
+++ b/pkgs/by-name/ya/yadal/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromCodeberg,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "yadal";
+  version = "0.4.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "tomkoid";
+    repo = "yadal";
+    tag = finalAttrs.version;
+    hash = "sha256-MOp1qlg/rittAcD/0JMvE1o/U+J6o66JRR8uVbdpw5Y=";
+  };
+
+  cargoHash = "sha256-J5huE4z8W9C2tVeir8VB7YmOROmr0umqZkbZSOo1iJs=";
+
+  meta = {
+    description = "Yet another TIDAL Hi-Res audio downloader for the CLI";
+    homepage = "https://codeberg.org/tomkoid/yadal";
+    license = lib.licenses.gpl3Only;
+    changelog = "https://codeberg.org/tomkoid/yadal/releases/tag/${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ tomkoid ];
+    mainProgram = "yadal";
+  };
+})
