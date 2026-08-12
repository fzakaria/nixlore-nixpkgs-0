From: "yaaaarn" <git@yarncat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qrc: init at 0.9.0
Date: Wed, 12 Aug 2026 13:35:47 +0000
Message-ID: <551886.patch.f6acec258c77@nixpkgs.nixlore.dev>
In-Reply-To: <551886@nixpkgs.nixlore.dev>
References: <551886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551886/commits/f6acec258c779880fd7e6cbe32aa7df13183cc78
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qr/qrc/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/qr/qrc/package.nix

diff --git a/pkgs/by-name/qr/qrc/package.nix b/pkgs/by-name/qr/qrc/package.nix
new file mode 100644
index 000000000000..f117da046416
--- /dev/null
+++ b/pkgs/by-name/qr/qrc/package.nix
@@ -0,0 +1,29 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+buildGoModule (finalAttrs: {
+  pname = "qrc";
+  version = "0.9.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "fumiyas";
+    repo = "qrc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-d0WGfdPC61PFLkxYFs+rdQnUUnR/gkYFyblOvdIUkl8=";
+  };
+
+  vendorHash = "sha256-u30FC0Agx/vnXWqXgF2LcaDjnbZn2tj2yNyB6KfgjV0=";
+
+  meta = {
+    homepage = "https://github.com/fumiyas/qrc";
+    description = "QR code generator for text terminals";
+    maintainers = with lib.maintainers; [ yarn ];
+    platforms = lib.platforms.all;
+    license = lib.licenses.mit;
+    mainProgram = "qrc";
+  };
+})
