From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] garm-reconcile: init at 0.1.0
Date: Sun, 22 Nov 2026 17:21:05 +0000
Message-ID: <591790.patch.78d65c784c25@nixpkgs.nixlore.dev>
In-Reply-To: <591790@nixpkgs.nixlore.dev>
References: <591790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591790/commits/78d65c784c256fed224e00c9fdb1bc94da318e8f
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/ga/garm-reconcile/package.nix | 44 ++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ga/garm-reconcile/package.nix

diff --git a/pkgs/by-name/ga/garm-reconcile/package.nix b/pkgs/by-name/ga/garm-reconcile/package.nix
new file mode 100644
index 000000000000..84a89413ff09
--- /dev/null
+++ b/pkgs/by-name/ga/garm-reconcile/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  garm,
+  nix-update-script,
+  nixosTests,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "garm-reconcile";
+  version = "0.1.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "katexochen";
+    repo = "garm-reconcile";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-l9qrfIZvLsNENJNAAYy7iUcdHtwsGDNyPAqL2qzg/Ng=";
+  };
+
+  vendorHash = "sha256-BSVasuE8ugpdKkNoLoQ+f0dtTBon0IKtRIp9Ua0Geto=";
+
+  ldflags = [ "-s" ];
+
+  nativeCheckInputs = [ garm ];
+
+  passthru = {
+    tests = {
+      inherit (nixosTests) garm-incus;
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Declarative configuration for GARM";
+    homepage = "https://github.com/katexochen/garm-reconcile";
+    changelog = "https://github.com/katexochen/garm-reconcile/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ katexochen ];
+    mainProgram = "garm-reconcile";
+    platforms = lib.platforms.linux;
+  };
+})
