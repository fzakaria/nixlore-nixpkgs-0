From: "claes" <claes@holmerson.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seniorpw: init at 0.8.1
Date: Sun, 14 Sep 2025 19:36:47 +0000
Message-ID: <442983.patch.6b4d87c084f5@nixpkgs.nixlore.dev>
In-Reply-To: <442983@nixpkgs.nixlore.dev>
References: <442983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442983/commits/6b4d87c084f51fe1ea45eef5c7e5d37837e036b8
X-GitHub-Login: claes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seniorpw/package.nix | 62 ++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/se/seniorpw/package.nix

diff --git a/pkgs/by-name/se/seniorpw/package.nix b/pkgs/by-name/se/seniorpw/package.nix
new file mode 100644
index 000000000000..76099418d2c7
--- /dev/null
+++ b/pkgs/by-name/se/seniorpw/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cargo,
+  rustc,
+  rustPlatform,
+  tree,
+  git,
+  wl-clipboard,
+  dmenu-wayland,
+}:
+stdenv.mkDerivation rec {
+  pname = "seniorpw";
+  version = "0.8.1";
+
+  src = fetchFromGitLab {
+    owner = "retirement-home";
+    repo = "seniorpw";
+    tag = version;
+    hash = "sha256-t5LSqeG1N9PbjS/KqwMrq30dUrxR26h692ttCFhvhcU=";
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+  ];
+
+  cargoRoot = "src/seniorpw";
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src cargoRoot;
+    hash = "sha256-6/GSrjikqC6pr7iRYFP48k2iTQLO1/djzu4/PVvGgf8";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail '--locked ' '--offline ' \
+      --replace-fail '$(PREFIX)/local/bin' '$(PREFIX)/bin' \
+      --replace-fail '$(PREFIX)/local/share' '$(PREFIX)/share'
+  '';
+
+  installPhase = ''
+    make install PREFIX=$out
+  '';
+
+  propagatedBuildInputs = [
+    tree
+    git
+    wl-clipboard
+    dmenu-wayland
+  ];
+
+  meta = {
+    description = "Password manager using age as backend, inspired by pass";
+    homepage = "https://gitlab.com/retirement-home/seniorpw";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ claes ];
+    platforms = lib.platforms.unix;
+    mainProgram = "seniorpw";
+  };
+}
