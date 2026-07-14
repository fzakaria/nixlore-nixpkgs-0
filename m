From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rura: 1.7.0 -> 1.9.0
Date: Tue, 14 Jul 2026 17:08:51 +0000
Message-ID: <541880.patch.2bce36b796b1@nixpkgs.nixlore.dev>
In-Reply-To: <541880@nixpkgs.nixlore.dev>
References: <541880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541880/commits/2bce36b796b1755da85b1e915e45a44d9a26492a
X-GitHub-Login: frantathefranta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b46aaf85f332c70aea298c2546bc98475b6d997a)
---
 pkgs/by-name/ru/rura/package.nix | 38 ++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ru/rura/package.nix

diff --git a/pkgs/by-name/ru/rura/package.nix b/pkgs/by-name/ru/rura/package.nix
new file mode 100644
index 000000000000..9cbf3d462f21
--- /dev/null
+++ b/pkgs/by-name/ru/rura/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  testers,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rura";
+  version = "1.9.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tlipinski";
+    repo = "rura";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+XfJc9FH9El36AL7s7wMy9TNILKvtYflRDZjeW9J3fg=";
+  };
+
+  cargoHash = "sha256-HBcKuQjRqVBItgIVUyNQiqfZxNVtyQgwr+5mTrlV3eM=";
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
+  meta = {
+    description = "Interactive TUI scratchpad for building shell pipelines";
+    homepage = "https://github.com/tlipinski/rura";
+    changelog = "https://github.com/tlipinski/rura/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ frantathefranta ];
+    mainProgram = "rura";
+  };
+})
