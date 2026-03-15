From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] palette: init at 3.0.0
Date: Sun, 15 Mar 2026 14:07:37 +0000
Message-ID: <500082.patch.a84fe2dabb55@nixpkgs.nixlore.dev>
In-Reply-To: <500082@nixpkgs.nixlore.dev>
References: <500082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500082/commits/a84fe2dabb553fb12dd854e95f7df3b7a474b4cd
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/palette/package.nix | 51 +++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/pa/palette/package.nix

diff --git a/pkgs/by-name/pa/palette/package.nix b/pkgs/by-name/pa/palette/package.nix
new file mode 100644
index 000000000000..d6596b8a0dbe
--- /dev/null
+++ b/pkgs/by-name/pa/palette/package.nix
@@ -0,0 +1,51 @@
+{
+  appstream,
+  desktop-file-utils,
+  fetchFromGitLab,
+  lib,
+  libadwaita,
+  meson,
+  ninja,
+  nix-update-script,
+  pkg-config,
+  stdenv,
+  vala,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "palette";
+  version = "3.0.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    group = "World";
+    owner = "design";
+    repo = "palette";
+    tag = finalAttrs.version;
+    hash = "sha256-DfLK5a2wJnwC8N90qOjSDNpMbM0jpauGTlgDwjQ5+kU=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    appstream
+    desktop-file-utils
+    meson
+    ninja
+    pkg-config
+    vala
+  ];
+
+  buildInputs = [
+    libadwaita
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Colour Palette tool";
+    homepage = "https://gitlab.gnome.org/World/design/palette";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "org.gnome.design.Palette";
+    maintainers = with lib.maintainers; [ hythera ];
+    platforms = lib.platforms.linux;
+  };
+})
