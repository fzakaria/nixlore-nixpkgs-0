From: "s0me1newithhand7s" <s0me1newithhand7s@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] statime: init at 0.4.0
Date: Sun, 19 Jul 2026 21:08:59 +0000
Message-ID: <543624.patch.4e8a4a131285@nixpkgs.nixlore.dev>
In-Reply-To: <543624@nixpkgs.nixlore.dev>
References: <543624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543624/commits/4e8a4a1312859e64fc5089eaefa225ada3ba7661
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: s0me1newithhand7s <s0me1newithhand7s@gmail.com>
---
 pkgs/by-name/st/statime/package.nix | 38 +++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/st/statime/package.nix

diff --git a/pkgs/by-name/st/statime/package.nix b/pkgs/by-name/st/statime/package.nix
new file mode 100644
index 000000000000..456807eb1af1
--- /dev/null
+++ b/pkgs/by-name/st/statime/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "statime";
+  version = "0.4.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "pendulum-project";
+    repo = "statime";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hevR2pGBG70bnGldSyWK6MGs6lA9R1Bj8sko2WwMTvs=";
+  };
+
+  cargoHash = "sha256-6/XUyOYmj5g6sO8RXEofHqsM08bUObFO3GoKgG1pyI0=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Implementation of the Precision Time Protocol (PTP) in Rust";
+    homepage = "https://github.com/pendulum-project/statime";
+    changelog = "https://github.com/pendulum-project/statime/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
+    maintainers = with lib.maintainers; [ s0me1newithhand7s ];
+    mainProgram = "statime";
+    platforms = lib.platforms.linux;
+  };
+})
