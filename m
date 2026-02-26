From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crosspipe: init at 0.1.1
Date: Thu, 26 Feb 2026 23:15:41 +0000
Message-ID: <494512.patch.7dd72a8dce18@nixpkgs.nixlore.dev>
In-Reply-To: <494512@nixpkgs.nixlore.dev>
References: <494512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494512/commits/7dd72a8dce18d5abc53e71662f918abae23aea64
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crosspipe/package.nix | 52 +++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/cr/crosspipe/package.nix

diff --git a/pkgs/by-name/cr/crosspipe/package.nix b/pkgs/by-name/cr/crosspipe/package.nix
new file mode 100644
index 000000000000..d9b38250ef31
--- /dev/null
+++ b/pkgs/by-name/cr/crosspipe/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  vala,
+  gtk4,
+  libadwaita,
+  libgee,
+  pipewire,
+  libxml2,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "crosspipe";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "dp0sk";
+    repo = "crosspipe";
+    tag = finalAttrs.version;
+    hash = "sha256-W3OKYdei/4l1uTQIXfzq6aaw2NF7dOBaAFkPTUFOLzA=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    vala
+    pkg-config
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+    libgee
+    pipewire
+    libxml2
+  ];
+
+  strictDeps = true;
+
+  meta = {
+    description = "PipeWire graph GTK4/Libadwaita GUI";
+    homepage = "https://github.com/dp0sk/crosspipe";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ qweered ];
+    mainProgram = "crosspipe";
+    platforms = lib.platforms.linux;
+  };
+})
