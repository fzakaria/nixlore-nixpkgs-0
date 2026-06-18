From: "jromer" <jelleromer@live.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mendingwall: init at 0.3.8
Date: Thu, 18 Jun 2026 18:52:15 +0000
Message-ID: <533067.patch.b5f4480bd81b@nixpkgs.nixlore.dev>
In-Reply-To: <533067@nixpkgs.nixlore.dev>
References: <533067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533067/commits/b5f4480bd81b2a3d4a108e20e2e3e17f49e2b619
X-GitHub-Login: jelleromer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mendingwall/package.nix | 58 +++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/me/mendingwall/package.nix

diff --git a/pkgs/by-name/me/mendingwall/package.nix b/pkgs/by-name/me/mendingwall/package.nix
new file mode 100644
index 000000000000..029face5d87e
--- /dev/null
+++ b/pkgs/by-name/me/mendingwall/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  wrapGAppsHook4,
+  meson,
+  blueprint-compiler,
+  glib,
+  gtk4,
+  libadwaita,
+  gettext,
+  appstream,
+  desktop-file-utils,
+  pkg-config,
+  ninja,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mendingwall";
+  version = "0.3.8";
+
+  src = fetchFromGitHub {
+    owner = "lawmurray";
+    repo = "mendingwall";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bt2DvbtwUaad5j2XpySA4KBfI4953tc1bHRuUUkS84M=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    meson
+    blueprint-compiler
+    gettext
+    appstream
+    desktop-file-utils
+    pkg-config
+    ninja
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    glib
+    gtk4
+    libadwaita
+  ];
+
+  meta = with lib; {
+    description = "Fix theme and menu inconsistencies when using multiple desktop environments";
+    homepage = "https://mendingwall.indii.org/";
+    changelog = "https://github.com/lawmurray/mendingwall/releases/tag/v${finalAttrs.version}";
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.jromer ];
+    platforms = platforms.linux;
+    mainProgram = "mendingwall";
+  };
+})
