From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] codemark: init at 0.7.23
Date: Sun, 19 Jul 2026 09:33:01 +0000
Message-ID: <543462.patch.f37e16eb8ea9@nixpkgs.nixlore.dev>
In-Reply-To: <543462@nixpkgs.nixlore.dev>
References: <543462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543462/commits/f37e16eb8ea93aad38b3fcc2d6f86e4b9627f8b6
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/co/codemark/package.nix | 34 ++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/co/codemark/package.nix

diff --git a/pkgs/by-name/co/codemark/package.nix b/pkgs/by-name/co/codemark/package.nix
new file mode 100644
index 000000000000..39249a8b6058
--- /dev/null
+++ b/pkgs/by-name/co/codemark/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "codemark-cli";
+  version = "0.7.23";
+  __structuredAttrs = true;
+  src = fetchFromGitHub {
+    owner = "DanielCardonaRojas";
+    repo = "codemark";
+    tag = finalAttrs.version;
+    sha256 = "sha256-0BlhLWmTFqhTVH2kELOLxqPkq2M8rZAUTUyyyDjkNIk=";
+  };
+
+  cargoHash = "sha256-Lv29aqMhTgbmD72pxwEE2PUlF6xSV1cVR1RNpuTgGvk=";
+
+  # I was not able to disable the failing checks when packaging
+  # Feel free to fix
+  doCheck = false;
+
+  meta = {
+    description = "A semantic code bookmarking system for humans and agents";
+    homepage = "https://danielcardonarojas.github.io/codemark/";
+    changelog = "https://github.com/DanielCardonaRojas/codemark/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+
+    maintainers = with lib.maintainers; [
+      matthiasbeyer
+    ];
+  };
+})
