From: "oliverpool" <git@olivier.pfad.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] hiprompt-gtk: init at 0.10
Date: Sat, 10 Oct 2026 16:02:56 +0000
Message-ID: <572532.patch.49ecca6b68ac@nixpkgs.nixlore.dev>
In-Reply-To: <572532@nixpkgs.nixlore.dev>
References: <572532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572532/commits/49ecca6b68ace9a88438ba1ced6edce341df25cc
X-GitHub-Login: oliverpool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hiprompt-gtk/package.nix | 50 ++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/hi/hiprompt-gtk/package.nix

diff --git a/pkgs/by-name/hi/hiprompt-gtk/package.nix b/pkgs/by-name/hi/hiprompt-gtk/package.nix
new file mode 100644
index 000000000000..2fde8a681d27
--- /dev/null
+++ b/pkgs/by-name/hi/hiprompt-gtk/package.nix
@@ -0,0 +1,50 @@
+{
+  fetchFromSourcehut,
+  hareHook,
+  hareThirdParty,
+  himitsu,
+  lib,
+  pkg-config,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hiprompt-gtk";
+  version = "0.10";
+
+  src = fetchFromSourcehut {
+    owner = "~sircmpwn";
+    repo = "hiprompt-gtk";
+    rev = finalAttrs.version;
+    hash = "sha256-YNOI3uhQtdXX90k5gmpT7vwC49AOuTt/ae6mHjO2Bgw=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    hareHook
+    pkg-config
+    himitsu
+    hareThirdParty.hare-gi
+    hareThirdParty.hare-adwaita
+    hareThirdParty.hare-gtk4-layer-shell
+  ];
+  buildInputs = [
+    # needed to get the propagatedBuildInputs
+    hareThirdParty.hare-gi
+    hareThirdParty.hare-adwaita
+    hareThirdParty.hare-gtk4-layer-shell
+  ];
+
+  installFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  meta = {
+    homepage = "https://git.sr.ht/~sircmpwn/hiprompt-gtk";
+    description = "GTK4 prompter for Himitsu";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ oliverpool ];
+    inherit (hareHook.meta) platforms badPlatforms;
+    mainProgram = "hiprompt-gtk";
+  };
+})
