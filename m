From: "Lily Ballard" <lily@ballards.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] detect: init at 0.3.0
Date: Sat, 22 Nov 2025 11:50:15 +0000
Message-ID: <463977.patch.31339e544d19@nixpkgs.nixlore.dev>
In-Reply-To: <463977@nixpkgs.nixlore.dev>
References: <463977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463977/commits/31339e544d19d428f4120d32827af895f788d7f3
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/detect/package.nix | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/de/detect/package.nix

diff --git a/pkgs/by-name/de/detect/package.nix b/pkgs/by-name/de/detect/package.nix
new file mode 100644
index 000000000000..df30fccdcbb7
--- /dev/null
+++ b/pkgs/by-name/de/detect/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "detect";
+  version = "0.3.0";
+
+  # if we use fetchCrate the tests fail, because the fixtures weren't included in the published crate
+  src = fetchFromGitHub {
+    owner = "inanna-malick";
+    repo = "detect";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8aLvHBt4HPpVb4676l7V1bZ3YJQ5W3/LZZU5oRCk+K4=";
+  };
+
+  cargoHash = "sha256-hAjFnpOgb31yQWVFFNGP0E8kT6G6OhB90kfkJsQtaWg=";
+
+  meta = {
+    description = "Expression-based file search combining name, content, metadata, and structured data predicates";
+    homepage = "https://github.com/inanna-malick/detect/";
+    changelog = "https://github.com/inanna-malick/detect/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = with lib.licenses; [
+      mit # or
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ lilyball ];
+    mainProgram = "detect";
+  };
+})
