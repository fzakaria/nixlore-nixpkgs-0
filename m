From: "wolfram444" <kamiltox2006@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tarmoqchi: init at 2.0.0
Date: Thu, 14 May 2026 09:21:46 +0000
Message-ID: <520053.patch.c45166b03576@nixpkgs.nixlore.dev>
In-Reply-To: <520053@nixpkgs.nixlore.dev>
References: <520053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520053/commits/c45166b03576efca75f0858e4e93b50c391da19f
X-GitHub-Login: wolfram444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tarmoqchi/package.nix | 38 +++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ta/tarmoqchi/package.nix

diff --git a/pkgs/by-name/ta/tarmoqchi/package.nix b/pkgs/by-name/ta/tarmoqchi/package.nix
new file mode 100644
index 000000000000..63fa65c3b07b
--- /dev/null
+++ b/pkgs/by-name/ta/tarmoqchi/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchurl,
+  ...
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "tarmoqchi";
+  version = "2.0.0";
+
+  src = fetchurl {
+    url = "https://github.com/floss-uz-community/tarmoqchi/archive/refs/tags/Tarmoqchi-${finalAttrs.version}.tar.gz";
+    hash = "sha256-II8MME5Lsp5aO3szwm/jF9M/ON95ZVLnt81KAS4p6nE=";
+  };
+  __structuredAttrs = true;
+
+  postInstall = ''
+    mv $out/bin/cli $out/bin/tarmoqchi
+  '';
+  vendorHash = "sha256-0Qxw+MUYVgzgWB8vi3HBYtVXSq/btfh4ZfV/m1chNrA=";
+  modRoot = "cli";
+
+  meta = {
+    description = "HTTP & TCP tunnelling";
+    platforms = with lib.platforms; linux ++ darwin;
+    mainProgram = "tarmoqchi";
+    homepage = "https://tarmoqchi.uz";
+    license = with lib.licenses; [
+      mit
+    ];
+    maintainers = with lib.maintainers; [
+      orzklv
+      wolfram444
+    ];
+  };
+
+})
