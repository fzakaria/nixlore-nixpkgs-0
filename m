From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] typography: init at 0.3.0
Date: Sun, 15 Mar 2026 14:07:38 +0000
Message-ID: <500082.patch.6a52b287ccdc@nixpkgs.nixlore.dev>
In-Reply-To: <500082@nixpkgs.nixlore.dev>
References: <500082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500082/commits/6a52b287ccdc22bbee919c1759c9dfdf37e22da9
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typography/package.nix | 49 ++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ty/typography/package.nix

diff --git a/pkgs/by-name/ty/typography/package.nix b/pkgs/by-name/ty/typography/package.nix
new file mode 100644
index 000000000000..cbfc3d1a6b06
--- /dev/null
+++ b/pkgs/by-name/ty/typography/package.nix
@@ -0,0 +1,49 @@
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
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "typography";
+  version = "0.3.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    group = "World";
+    owner = "design";
+    repo = "typography";
+    tag = finalAttrs.version;
+    hash = "sha256-XAoqB3Gvd/sRrbM4m5s3aYia7bZgPB9UEJ26Bzkj8Ws=";
+    forceFetchGit = true;
+  };
+
+  nativeBuildInputs = [
+    appstream
+    desktop-file-utils
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    libadwaita
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool for looking up text styles";
+    homepage = "https://gitlab.gnome.org/World/design/typography";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "org.gnome.design.Typography";
+    maintainers = with lib.maintainers; [ hythera ];
+    platforms = lib.platforms.linux;
+  };
+})
