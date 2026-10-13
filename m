From: "Lukas" <37246258+1H0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] server-mono: init at 0.1.0
Date: Tue, 13 Oct 2026 20:35:54 +0000
Message-ID: <573760.patch.23d44b80a761@nixpkgs.nixlore.dev>
In-Reply-To: <573760@nixpkgs.nixlore.dev>
References: <573760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573760/commits/23d44b80a76103a557067020d16aa8dba394598e
X-GitHub-Login: 1H0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/server-mono/package.nix | 37 +++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/se/server-mono/package.nix

diff --git a/pkgs/by-name/se/server-mono/package.nix b/pkgs/by-name/se/server-mono/package.nix
new file mode 100644
index 000000000000..2bce136c9554
--- /dev/null
+++ b/pkgs/by-name/se/server-mono/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  installFonts,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "server-mono";
+  version = "0.1.0";
+
+  src = fetchzip {
+    url = "https://github.com/internet-development/www-server-mono/releases/download/v${finalAttrs.version}/ServerMono-fonts.zip";
+    hash = "sha256-e8dOflWAC8Q8g2q3DiofW+LEpmPduklbj8+vxoumP70=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ installFonts ];
+  postPatch = ''
+    rm extras/ -rf
+  '';
+
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
+  meta = {
+    description = "Monospace typeface inspired by typewriters, SF Mono, ASCII art and command-line tools";
+    homepage = "https://servermono.com/";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ lks ];
+  };
+})
