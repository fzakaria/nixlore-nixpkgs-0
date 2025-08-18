From: "Xaver Wenhart" <git@xavwe.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rofi-nerdy: init at 0.0.8
Date: Mon, 18 Aug 2025 22:59:29 +0000
Message-ID: <434862.patch.afdb7f1ebf42@nixpkgs.nixlore.dev>
In-Reply-To: <434862@nixpkgs.nixlore.dev>
References: <434862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434862/commits/afdb7f1ebf4247dae1353aa776bbfb85c2a0690d
X-GitHub-Login: xavwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rofi-nerdy/package.nix | 38 ++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ro/rofi-nerdy/package.nix

diff --git a/pkgs/by-name/ro/rofi-nerdy/package.nix b/pkgs/by-name/ro/rofi-nerdy/package.nix
new file mode 100644
index 000000000000..34ba2842c133
--- /dev/null
+++ b/pkgs/by-name/ro/rofi-nerdy/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  glib,
+  cairo,
+  pango,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rofi-nerdy";
+  version = "0.0.8";
+
+  src = fetchFromGitHub {
+    owner = "Rolv-Apneseth";
+    repo = "rofi-nerdy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RiQ8bP7Q1ItZfCO94R95aTenqVOD45ohfUdmtDn0r9k=";
+  };
+
+  cargoHash = "sha256-NvS38uTqlBTUmRg2z0Faa5bTlRC/DTXQU3MCcSmPerA=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    glib
+    cairo
+    pango
+  ];
+
+  meta = {
+    description = "Nerd font icon selector plugin for rofi";
+    homepage = "https://github.com/Rolv-Apneseth/rofi-nerdy";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ xavwe ];
+    platforms = lib.platforms.linux;
+  };
+})
