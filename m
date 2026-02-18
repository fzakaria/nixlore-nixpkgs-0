From: "Salvatore Giarracca" <salvogiarracca07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cursor-clip: init at unstable-2026-02-17
Date: Wed, 18 Feb 2026 11:30:35 +0000
Message-ID: <491737.patch.3d6c2e2e4dde@nixpkgs.nixlore.dev>
In-Reply-To: <491737@nixpkgs.nixlore.dev>
References: <491737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491737/commits/3d6c2e2e4dde353c209c788e6e15cb15063ed036
X-GitHub-Login: Salvogiarracca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         |  6 ++++
 pkgs/by-name/cu/cursor-clip/package.nix | 47 +++++++++++++++++++++++++
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/cu/cursor-clip/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 606965a0a0e1..7941241e1d28 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23560,6 +23560,12 @@
     githubId = 78461130;
     keys = [ { fingerprint = "CA52 EE7B E681 720E 32B6  6792 FE52 FD65 B76E 4751"; } ];
   };
+  salvogiarracca = {
+    name = "Salvatore Giarracca";
+    email = "salvogiarracca07@gmail.com";
+    github = "Salvogiarracca";
+    githubId = 39529770;
+  };
   samalws = {
     email = "sam@samalws.com";
     name = "Sam Alws";
diff --git a/pkgs/by-name/cu/cursor-clip/package.nix b/pkgs/by-name/cu/cursor-clip/package.nix
new file mode 100644
index 000000000000..a263eef50783
--- /dev/null
+++ b/pkgs/by-name/cu/cursor-clip/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  gtk4,
+  libadwaita,
+  gtk4-layer-shell,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cursor-clip";
+  version = "unstable-2026-02-17";
+
+  src = fetchFromGitHub {
+    owner = "Sirulex";
+    repo = "cursor-clip";
+    rev = "e8015f48782ff91c02cf9d624b8602f10ad5fdaf";
+    hash = "sha256-d/7w0yuOsKc41h5z8H9NQ/iOW0fW5E6w8ffcPBt0FuM=";
+  };
+
+  cargoHash = "sha256-nIbrapOUcTsHSn1nxEZtzSdDzPzIVuslri7Va94slOE=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+    gtk4-layer-shell
+  ];
+
+  meta = {
+    description = "GTK4 clipboard manager with dynamic cursor positioning for Wayland";
+    longDescription = ''
+      A Wayland clipboard manager built with Rust, GTK4, Libadwaita, and
+      Wayland Layer Shell. Features a Windows 11-style clipboard history
+      interface that appears at the current mouse cursor position.
+    '';
+    homepage = "https://github.com/Sirulex/cursor-clip";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ salvogiarracca ];
+    mainProgram = "cursor-clip";
+    platforms = lib.platforms.linux;
+  };
+}
