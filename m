From: "kruziikrel13" <dev@michaelpetersen.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] budget-tracker-tui: init at v1.2.0
Date: Mon, 01 Dec 2025 00:40:15 +0000
Message-ID: <466690.patch.7ca232b1fad5@nixpkgs.nixlore.dev>
In-Reply-To: <466690@nixpkgs.nixlore.dev>
References: <466690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466690/commits/7ca232b1fad5cbc4f997c512897ea368c0493c2e
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/bu/budget-tracker-tui/package.nix | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/bu/budget-tracker-tui/package.nix

diff --git a/pkgs/by-name/bu/budget-tracker-tui/package.nix b/pkgs/by-name/bu/budget-tracker-tui/package.nix
new file mode 100644
index 000000000000..eefc36c42ac0
--- /dev/null
+++ b/pkgs/by-name/bu/budget-tracker-tui/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "budget-tracker-tui";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "Feromond";
+    repo = "budget_tracker_tui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KCF53rA8ij3/jo1pjvqA5p5hSgl2miqeI8X7wkkOaHk=";
+  };
+  cargoHash = "sha256-2cDXd827wZC4FT0FhGuMtHXJgMY/bHj5NDU71Zro+vs=";
+
+  meta = {
+    homepage = "https://github.com/Feromond/budget_tracker_tui";
+    description = "Terminal User Interface (TUI) budget tracker";
+    changelog = "https://github.com/Feromond/budget_tracker_tui/releases/tag/v${finalAttrs.version}";
+    mainProgram = "Budget_Tracker";
+    license = lib.licenses.gpl3;
+    maintainers = [ lib.maintainers.kruziikrel13 ];
+  };
+})
