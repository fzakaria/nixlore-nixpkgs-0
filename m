From: "Farid Zakaria" <farid.m.zakaria@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bpflinter: init at v0.3.0
Date: Fri, 26 Dec 2025 18:37:54 +0000
Message-ID: <474393.patch.9cd450cb98c5@nixpkgs.nixlore.dev>
In-Reply-To: <474393@nixpkgs.nixlore.dev>
References: <474393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474393/commits/9cd450cb98c5bb1f05dc14bb857e872f3327a1d6
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bp/bpflinter/package.nix | 28 +++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/bp/bpflinter/package.nix

diff --git a/pkgs/by-name/bp/bpflinter/package.nix b/pkgs/by-name/bp/bpflinter/package.nix
new file mode 100644
index 000000000000..c20e970d9e3f
--- /dev/null
+++ b/pkgs/by-name/bp/bpflinter/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  fetchpatch,
+  nix-update-script,
+  fetchCrate,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "bpflinter";
+  version = "0.1.5";
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-oX4fgUKOASiI/NMFSjr6afmyg1VBK44lqni+xBXlZLo=";
+  };
+
+  cargoHash = "sha256-3TIWrqgePnBMEJFB5fkch5ycU4NXE6JlbUpq9/8DbHc=";
+
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    mainProgram = "bpflinter";
+    description = "Linting functionality for BPF C programs";
+    homepage = "https://github.com/d-e-s-o/bpflint";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ fzakaria ];
+  };
+})
