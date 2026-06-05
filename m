From: "Tomas Rivera" <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] budget_tracker_tui: init at 1.4.0
Date: Fri, 05 Jun 2026 18:35:48 +0000
Message-ID: <528531.patch.8376dc5d4a05@nixpkgs.nixlore.dev>
In-Reply-To: <528531@nixpkgs.nixlore.dev>
References: <528531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528531/commits/8376dc5d4a0586c22cd3a7396f72ebdbba115b52
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/bu/budget-tracker-tui/package.nix | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/bu/budget-tracker-tui/package.nix

diff --git a/pkgs/by-name/bu/budget-tracker-tui/package.nix b/pkgs/by-name/bu/budget-tracker-tui/package.nix
new file mode 100644
index 000000000000..ad6125fbebfe
--- /dev/null
+++ b/pkgs/by-name/bu/budget-tracker-tui/package.nix
@@ -0,0 +1,31 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "budget-tracker-tui";
+  version = "1.4.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Feromond";
+    repo = "budget_tracker_tui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rVNAYMfTGYRepeNSlm+d/bJq11lRNFZjpoQjQpclSzY=";
+  };
+  cargoHash = "sha256-u9XlckBJCRzpmY+Hs5x9cBWtxIN1zwMuIYMCuS7i6rQ=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/Feromond/budget_tracker_tui";
+    description = "Terminal User Interface (TUI) budget tracker";
+    changelog = "https://github.com/Feromond/budget_tracker_tui/releases/tag/${finalAttrs.src.tag}";
+    mainProgram = "Budget_Tracker";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ tomasrivera ];
+  };
+})
