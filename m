From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] benhsm-minesweeper: init at 0.3.1
Date: Sat, 27 Sep 2025 13:10:31 +0000
Message-ID: <446639.patch.c0f2682bb424@nixpkgs.nixlore.dev>
In-Reply-To: <446639@nixpkgs.nixlore.dev>
References: <446639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446639/commits/c0f2682bb424ca6b3dbb8016357eae5cc455c399
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/be/benhsm-minesweeper/package.nix | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/be/benhsm-minesweeper/package.nix

diff --git a/pkgs/by-name/be/benhsm-minesweeper/package.nix b/pkgs/by-name/be/benhsm-minesweeper/package.nix
new file mode 100644
index 000000000000..1595af65bcf9
--- /dev/null
+++ b/pkgs/by-name/be/benhsm-minesweeper/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "benhsm-minesweeper";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "benhsm";
+    repo = "minesweeper";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4ahevo/dogjcJ6GRqVZKYapy1x16F+U6vEsgpt2RdiE=";
+  };
+
+  vendorHash = "sha256-UvvoL7Us201B13M4vwOZEhSB0slAzXCs+9wzJIDictQ=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Simple terminal-based implementation of Minesweeper";
+    homepage = "https://github.com/benhsm/minesweeper";
+    changelog = "https://github.com/benhsm/minesweeper/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "minesweeper";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ Zaczero ];
+  };
+})
