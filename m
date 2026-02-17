From: =?utf-8?q?Moritz_B=C3=B6hme?= <github@moritz.place>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prose: init at 0.5.0
Date: Tue, 17 Feb 2026 19:07:28 +0000
Message-ID: <491470.patch.2a38bf44be4f@nixpkgs.nixlore.dev>
In-Reply-To: <491470@nixpkgs.nixlore.dev>
References: <491470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491470/commits/2a38bf44be4f57c4ac61242815d3ca271e116c27
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nettika <131948390+nettika-cat@users.noreply.github.com>
---
 pkgs/by-name/pr/prose/package.nix | 37 +++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/pr/prose/package.nix

diff --git a/pkgs/by-name/pr/prose/package.nix b/pkgs/by-name/pr/prose/package.nix
new file mode 100644
index 000000000000..3754aa9ef2c7
--- /dev/null
+++ b/pkgs/by-name/pr/prose/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  testers,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "prose";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "jgdavey";
+    repo = "prose";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-e3NkG05ZKpUmlxO4cJbEvCZbrp7tg9rP0jMCAzYFVCI=";
+  };
+
+  cargoHash = "sha256-6LRQ94ZtnlSCM1pRMhPGDSDEacFEUL0UiQAfoZZ3MMM=";
+
+  passthru = {
+    tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "A CLI utility to reformat text";
+    homepage = "https://github.com/jgdavey/prose";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ MoritzBoehme ];
+    mainProgram = "prose";
+  };
+})
