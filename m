From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] craft-i18n: init at 0-unstable-2026-11-04
Date: Wed, 04 Nov 2026 17:23:35 +0000
Message-ID: <583247.patch.973134a2601e@nixpkgs.nixlore.dev>
In-Reply-To: <583247@nixpkgs.nixlore.dev>
References: <583247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583247/commits/973134a2601e15feaad4d307c629cf47aa4f3e33
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/craft-i18n/package.nix | 40 ++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/cr/craft-i18n/package.nix

diff --git a/pkgs/by-name/cr/craft-i18n/package.nix b/pkgs/by-name/cr/craft-i18n/package.nix
new file mode 100644
index 000000000000..dfe6551270d9
--- /dev/null
+++ b/pkgs/by-name/cr/craft-i18n/package.nix
@@ -0,0 +1,40 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "craft-i18n";
+  version = "0-unstable-2026-11-04";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "storytold";
+    repo = "craft-i18n";
+    rev = "9d6d54d6d9ff603cc41e12e5f6ba51af3554ab66";
+    hash = "sha256-Y9/L81MircA76USE4GSbRqei8XHQhxlvov1jhkhOaB8=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -R locales language-data $out/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Shared translations and proofing language data for the ArtCraft suite (CRAFT_I18N_DIR)";
+    homepage = "https://github.com/storytold/craft-i18n";
+    license = lib.licenses.OR [
+      lib.licenses.mit
+      lib.licenses.asl20
+    ];
+    maintainers = with lib.maintainers; [ cleboost ];
+    platforms = lib.platforms.all;
+  };
+}
