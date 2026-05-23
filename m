From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marelle: init at 1.004
Date: Sat, 23 May 2026 16:54:54 +0000
Message-ID: <523407.patch.26faa80acc00@nixpkgs.nixlore.dev>
In-Reply-To: <523407@nixpkgs.nixlore.dev>
References: <523407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523407/commits/26faa80acc00b2ba331ccdcdfeff426f33a8afee
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/marelle/package.nix | 44 +++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ma/marelle/package.nix

diff --git a/pkgs/by-name/ma/marelle/package.nix b/pkgs/by-name/ma/marelle/package.nix
new file mode 100644
index 000000000000..86677a1b0302
--- /dev/null
+++ b/pkgs/by-name/ma/marelle/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitLab,
+  installFonts,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "marelle";
+  version = "1.004";
+
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
+  src = fetchFromGitLab {
+    domain = "forge.apps.education.fr";
+    owner = "marelle";
+    repo = "marelle.forge.apps.education.fr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BNUNHQ7Vjh34CPMd+YG2aVc1ttg65LUKH0ToJ1VAw2U=";
+  };
+
+  # public/fonts/ duplicates fonts/webfonts/
+  postPatch = ''
+    rm -rf public/fonts
+  '';
+
+  nativeBuildInputs = [
+    installFonts
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Cursive font for teaching handwritting in primary school";
+    homepage = "https://marelle.forge.apps.education.fr";
+    license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [ nim65s ];
+    platforms = lib.platforms.all;
+  };
+})
