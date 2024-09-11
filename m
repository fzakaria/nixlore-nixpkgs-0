From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/33] qubes-desktop-linux-kde: init at 4.2.0
Date: Wed, 11 Sep 2024 15:55:47 +0000
Message-ID: <341215.patch.474ac83d2b56@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215/commits/474ac83d2b56a46298c4819d40905384d062f92b
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qu/qubes-desktop-linux-kde/package.nix    | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/qu/qubes-desktop-linux-kde/package.nix

diff --git a/pkgs/by-name/qu/qubes-desktop-linux-kde/package.nix b/pkgs/by-name/qu/qubes-desktop-linux-kde/package.nix
new file mode 100644
index 000000000000..fc80ed9f1c42
--- /dev/null
+++ b/pkgs/by-name/qu/qubes-desktop-linux-kde/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3,
+}:
+let
+  inherit (python3.pkgs) qubes-core-admin-client;
+  version = "4.2.0";
+  src = fetchFromGitHub {
+    owner = "QubesOS";
+    repo = "qubes-desktop-linux-kde";
+    rev = "refs/tags/R${version}";
+    hash = "sha256-25j3aii64wAGjm/orMMPGO08Dx/adOufr0Lcbn8A848=";
+  };
+in
+# NOTE: Only window colorschema generator is packaged here, original
+# also has such things as changing default panel configuration, which is not wanted.
+stdenv.mkDerivation {
+  inherit version src;
+  pname = "qubes-desktop-linux-kde";
+
+  postPatch = ''
+    substituteInPlace qubes-generate-color-palette.desktop \
+      --replace-fail "Exec=" "Exec=$out/libexec/"
+    substituteInPlace qubes-generate-color-palette \
+      --replace-fail "#!/usr/bin/python3" "Exec=#!/usr/bin/env python3"
+  '';
+
+  nativeBuildInputs = [
+    python3.pkgs.wrapPython
+  ];
+
+  buildPhase = "true";
+
+  installPhase = ''
+    mkdir -p $out/{libexec,etc/xdg/autostart}
+    cp qubes-generate-color-palette $out/libexec/
+    cp qubes-generate-color-palette.desktop $out/etc/xdg/autostart/
+    wrapPythonProgramsIn $out/libexec ${qubes-core-admin-client}
+  '';
+}
