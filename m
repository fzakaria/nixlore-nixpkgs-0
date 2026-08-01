From: "millia ampora" <198710911+dappermint@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ratatouille: init at 0.90.0
Date: Sat, 01 Aug 2026 23:58:52 +0000
Message-ID: <548266.patch.d9148c94336c@nixpkgs.nixlore.dev>
In-Reply-To: <548266@nixpkgs.nixlore.dev>
References: <548266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548266/commits/d9148c94336c5f3183d8c515510bdcb8583b6b23
X-GitHub-Login: dappermint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ratatouille/package.nix | 49 +++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ra/ratatouille/package.nix

diff --git a/pkgs/by-name/ra/ratatouille/package.nix b/pkgs/by-name/ra/ratatouille/package.nix
new file mode 100644
index 000000000000..a7c81a24f067
--- /dev/null
+++ b/pkgs/by-name/ra/ratatouille/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "ratatouille";
+  version = "0.90.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "dappermint";
+    repo = "ratatouille";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yzSrI93yRESEPScxh1VyxsYzLBJIfJQLA4VP208vIO8=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    ln -s ratatouille "$out/bin/rat"
+  '';
+
+  meta = {
+    description = "Whole-surface macOS storage accounting and cleanup TUI";
+    longDescription = ''
+      Terminal app that accounts for every byte of a Mac's storage instead of
+      listing findings. It maps the APFS containers, walks the data volume with
+      a device-bounded scan where each level sums to its parent, names the space
+      it could not read rather than dropping it, and reports filesystem health
+      from SMART and NVMe error counters. Cleanup uses each tool's own supported
+      command and moves path-based removals to Trash.
+    '';
+    homepage = "https://github.com/dappermint/ratatouille";
+    changelog = "https://github.com/dappermint/ratatouille/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "ratatouille";
+    maintainers = with lib.maintainers; [ dappermint ];
+    platforms = lib.platforms.darwin;
+  };
+})
