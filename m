From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peppercarrot-fonts: init at v1.0.0
Date: Mon, 24 Nov 2025 17:43:41 +0000
Message-ID: <464636.patch.cd3a7e4833e4@nixpkgs.nixlore.dev>
In-Reply-To: <464636@nixpkgs.nixlore.dev>
References: <464636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464636/commits/cd3a7e4833e487d1bc24d8504a937ac94752c052
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: pancaek <20342389+pancaek@users.noreply.github.com>
---
 .../by-name/pe/peppercarrot-fonts/package.nix | 90 +++++++++++++++++++
 1 file changed, 90 insertions(+)
 create mode 100644 pkgs/by-name/pe/peppercarrot-fonts/package.nix

diff --git a/pkgs/by-name/pe/peppercarrot-fonts/package.nix b/pkgs/by-name/pe/peppercarrot-fonts/package.nix
new file mode 100644
index 000000000000..e041c32ec2b9
--- /dev/null
+++ b/pkgs/by-name/pe/peppercarrot-fonts/package.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  fetchFromGitLab,
+  fontforge,
+  stdenvNoCC,
+  installFonts,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "peppercarrot-fonts";
+  version = "1.0.0";
+
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
+  src = fetchFromGitLab {
+    domain = "framagit.org";
+    owner = "peppercarrot";
+    repo = "fonts";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tabiNRJZRwSYGV3DtXhg0C78E7TlDQYcpa/5bJrkhfs=";
+  };
+
+  # Other folders include third-party fonts for other alphabets
+  sourceRoot = "${finalAttrs.src.name}/Latin";
+
+  postPatch = ''
+    # Some fonts are duplicated with symlinks
+    find . -type l -delete
+
+    # Already in pkgs.yanone-kaffeesatz
+    rm YanoneKaffeesatz*
+  '';
+
+  nativeBuildInputs = [
+    fontforge
+    installFonts
+  ];
+
+  # Those are only built as woff2
+  buildPhase = ''
+    runHook preBuild
+    fontforge -lang=ff -c 'Open("sources/Handserah.sfd"); Generate("Handserah.otf")'
+    fontforge -lang=ff -c 'Open("sources/PepperCarrot.sfd"); Generate("PepperCarrot.otf")'
+    runHook postBuild
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Open fonts used in the webcomic Pepper&Carrot";
+    homepage = "https://www.peppercarrot.com/en/fonts";
+    changelog = "https://framagit.org/peppercarrot/fonts/-/blob/master/CHANGELOG.md";
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.nim65s ];
+    license =
+      with lib.licenses;
+      let
+        gpl2font = {
+          deprecated = true;
+          free = true;
+          fullName = "GNU General Public License v2.0 w/Font exception";
+          redistributable = true;
+          shortName = "gpl2font";
+          spdxId = " GPL-2.0-with-font-exception";
+          url = "https://spdx.org/licenses/GPL-2.0-with-font-exception.html";
+        };
+        ofl10 = {
+          deprecated = false;
+          free = true;
+          fullName = "SIL Open Font License 1.0";
+          redistributable = true;
+          shortName = "ofl10";
+          spdxId = "OFL-1.0";
+          url = "https://spdx.org/licenses/OFL-1.0.html";
+        };
+      in
+      [
+        asl20
+        cc-by-30
+        gpl2font
+        gpl3
+        mplus
+        ofl
+        ofl10
+      ];
+  };
+})
