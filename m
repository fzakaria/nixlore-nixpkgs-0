From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bmm: init at 0.3.0
Date: Tue, 29 Jul 2025 18:22:21 +0000
Message-ID: <429426.patch.0bb7d3c0da54@nixpkgs.nixlore.dev>
In-Reply-To: <429426@nixpkgs.nixlore.dev>
References: <429426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429426/commits/0bb7d3c0da54549db1cad929c22ffe33f32bd114
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bm/bmm/package.nix | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/bm/bmm/package.nix

diff --git a/pkgs/by-name/bm/bmm/package.nix b/pkgs/by-name/bm/bmm/package.nix
new file mode 100644
index 000000000000..a73dff2e6f5b
--- /dev/null
+++ b/pkgs/by-name/bm/bmm/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "bmm";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "dhth";
+    repo = "bmm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sfAUvvZ/LKOXfnA0PB3LRbPHYoA+FJV4frYU+BpC6WI=";
+  };
+
+  cargoHash = "sha256-+o8bYi4Pe9zwiDBUMllpF+my7gp3iLX0+DntFtN7PoI=";
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Get to your bookmarks in a flash";
+    homepage = "https://github.com/dhth/bmm";
+    changelog = "https://github.com/dhth/bmm/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ faukah ];
+    mainProgram = "bmm";
+  };
+})
