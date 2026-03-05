From: "Gereon Schomber" <gereon.schomber@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] outlay: init at v1.0
Date: Thu, 05 Mar 2026 16:20:42 +0000
Message-ID: <496936.patch.9063f2848dcd@nixpkgs.nixlore.dev>
In-Reply-To: <496936@nixpkgs.nixlore.dev>
References: <496936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496936/commits/9063f2848dcd79a90446ded8ec5b4b4c398becaa
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ou/outlay/package.nix | 41 ++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ou/outlay/package.nix

diff --git a/pkgs/by-name/ou/outlay/package.nix b/pkgs/by-name/ou/outlay/package.nix
new file mode 100644
index 000000000000..5ef1b00a2b2f
--- /dev/null
+++ b/pkgs/by-name/ou/outlay/package.nix
@@ -0,0 +1,41 @@
+{
+  fetchzip,
+  lib,
+
+  gtk4,
+  libadwaita,
+  sqlite,
+
+  pkg-config,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "outlay";
+  version = "1.0";
+  src = fetchzip {
+    url = "https://git.lashman.live/lashman/${finalAttrs.pname}/archive/v${finalAttrs.version}.tar.gz";
+    hash = "sha256-Y3L5QmrycLC4aMqgsDzZAWMxrezQv/+MCoLRRnUiwA8=";
+  };
+  cargoHash = "sha256-hZEvrXjsrdOYmoDf/SoR1a4AZZJRz7MeVv5VCbULXhM=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    gtk4
+    libadwaita
+    sqlite
+  ];
+
+  postInstall = ''
+    mkdir -p $out/share
+    cp -r outlay-gtk/data/icons $out/share
+  '';
+
+  meta = {
+    description = "Desktop finance app";
+    homepage = "https://apps.lashman.live/outlay";
+    license = lib.licenses.cc0;
+    mainProgram = "outlay-gtk";
+    maintainers = [ lib.maintainers.IncredibleLaser ];
+  };
+})
