From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-clean-all: init at 0.6.5
Date: Mon, 05 Oct 2026 07:43:29 +0000
Message-ID: <570415.patch.394c0495e980@nixpkgs.nixlore.dev>
In-Reply-To: <570415@nixpkgs.nixlore.dev>
References: <570415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570415/commits/394c0495e980e006437a8f0ed55c29f061b7ca5a
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/ca/cargo-clean-all/package.nix | 37 +++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-clean-all/package.nix

diff --git a/pkgs/by-name/ca/cargo-clean-all/package.nix b/pkgs/by-name/ca/cargo-clean-all/package.nix
new file mode 100644
index 000000000000..52eec10ae4c8
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-clean-all/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cargo-clean-all";
+  version = "0.6.5";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "dnlmlr";
+    repo = "cargo-clean-all";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-CJzjw/g0Ap7TKC2m+bVlH+/iCUOQITmE6HGvrNzWQ3o=";
+  };
+
+  cargoHash = "sha256-9Qv2/XacE82AtZCZS5vtSeVdnD6Ugs+Qn/EVevMndQM=";
+
+  meta = {
+    description = "Fast recursive detection and cleaning of rust projects with interactive TUI and filters";
+    longDescription = ''
+      Fast recursive detection and cleaning of rust projects with interactive
+      TUI and filters. Find rust projects anywhere that meet conditions like
+      "last used more than 3 days ago" or "freable size > 1GB" and then clean
+      them in record time
+    '';
+    homepage = "https://github.com/dnlmlr/cargo-clean-all";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      matthiasbeyer
+    ];
+    mainProgram = "cargo-clean-all";
+  };
+})
