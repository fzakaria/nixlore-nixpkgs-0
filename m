From: "Ayush Pramanik" <ayushpramanik399@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Add review heatmap file
Date: Sat, 02 Aug 2025 02:39:30 +0000
Message-ID: <430270.patch.e99b1a06086e@nixpkgs.nixlore.dev>
In-Reply-To: <430270@nixpkgs.nixlore.dev>
References: <430270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430270/commits/e99b1a06086e21000726651780a2410fb7cd968c
X-GitHub-Login: dastarruer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../anki/addons/review-heatmap/default.nix    | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/games/anki/addons/review-heatmap/default.nix

diff --git a/pkgs/games/anki/addons/review-heatmap/default.nix b/pkgs/games/anki/addons/review-heatmap/default.nix
new file mode 100644
index 000000000000..1e2003b8345e
--- /dev/null
+++ b/pkgs/games/anki/addons/review-heatmap/default.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  anki-utils,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+anki-utils.buildAnkiAddon (finalAttrs: {
+  pname = "review-heatmap";
+  version = "0-unstable-2025-8-1";
+  src = fetchFromGitHub {
+    owner = "glutanimate";
+    repo = "review-heatmap";
+    rev = finalAttrs.version;
+    sparseCheckout = [ "src/addon" ];
+    hash = "sha256-28DJq2l9DP8O6OsbNQCZ0pm4S6CQ3Yz0Vfvlj+iQw8Y=";
+  };
+  sourceRoot = "${finalAttrs.src.name}/src/addon";
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    description = "Add a heatmap graph to Anki to visulaize your past and future card-review activity";
+    homepage = "https://github.com/glutanimate/review-heatmap";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ junestepp ];
+  };
+})
