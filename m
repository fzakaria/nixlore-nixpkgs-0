From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/33] qubes-artwork: init at 4.3.2-1
Date: Wed, 11 Sep 2024 15:55:50 +0000
Message-ID: <341215.patch.28ee223e83fa@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215/commits/28ee223e83fa92b187e20891df481c4eb5e0c87d
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/qubes-artwork/package.nix | 51 +++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/qu/qubes-artwork/package.nix

diff --git a/pkgs/by-name/qu/qubes-artwork/package.nix b/pkgs/by-name/qu/qubes-artwork/package.nix
new file mode 100644
index 000000000000..7318da22fa42
--- /dev/null
+++ b/pkgs/by-name/qu/qubes-artwork/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  graphicsmagick,
+  inkscape,
+  python3,
+}:
+let
+  version = "4.3.2-1";
+  src = fetchFromGitHub {
+    owner = "QubesOS";
+    repo = "qubes-artwork";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-FIBby9mB/Q6vdGCNJGf17p3ZB7H5Hy4N9XDfaPUEjgs=";
+  };
+
+in
+stdenv.mkDerivation {
+  inherit version src;
+  pname = "qubes-artwork";
+
+  postPatch = ''
+    substituteInPlace bin/mkpadlock.py \
+      --replace-fail "/usr/bin/python3" "${python3.withPackages (p: [p.qubes-imgconverter])}/bin/python3"
+  '';
+
+  nativeBuildInputs = [
+    graphicsmagick
+    inkscape
+  ];
+
+  postInstall = ''
+    mv $out/usr/* $out/
+    rm -d $out/usr
+  '';
+
+  makeFlags = [
+    "DESTDIR=$(out)"
+  ];
+
+  # TODO: Carefully study license. As far as I can see there is no problems with
+  # redistribution, but I think to needs what counts as modification here.
+  meta = {
+    description = "QubesOS icons/wallpapers";
+    homepage = "https://qubes-os.org";
+    license = with lib.licenses; [ cc-by-nc-sa-40 gpl2Plus ];
+    maintainers = with lib.maintainers; [ lach sigmasquadron ];
+    platforms = lib.platforms.all;
+  };
+}
