From: "Notarin Steele" <424c414e4b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mew: init at 1.0-unstable-2025-06-20
Date: Thu, 20 Nov 2025 04:28:34 +0000
Message-ID: <463370.patch.935631dc4dc6@nixpkgs.nixlore.dev>
In-Reply-To: <463370@nixpkgs.nixlore.dev>
References: <463370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463370/commits/935631dc4dc6a53420b59a9b0d7c1c0ef13af708
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mew/package.nix | 62 +++++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/me/mew/package.nix

diff --git a/pkgs/by-name/me/mew/package.nix b/pkgs/by-name/me/mew/package.nix
new file mode 100644
index 000000000000..ea7345ccfa51
--- /dev/null
+++ b/pkgs/by-name/me/mew/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitea,
+
+  # nativeBuildInputs
+  pkg-config,
+
+  # buildInputs
+  fcft,
+  libxkbcommon,
+  pixman,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+}:
+stdenv.mkDerivation {
+  pname = "mew";
+  version = "1.0-unstable-2025-06-20";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "sewn";
+    repo = "mew";
+    rev = "af6440da8fe6683cf0b873e0a98c293bf02c3447";
+    hash = "sha256-NbpYITHO81fnaDY0dtolaUBdRqQNKwHQz/lBQMOHM5c=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    fcft
+    libxkbcommon
+    pixman
+    wayland
+    wayland-protocols
+    wayland-scanner
+  ];
+
+  makeFlags = [
+    # The PREFIX var is hardcoded in the makefile.
+    "PREFIX=$(out)"
+  ];
+
+  postFixup = ''
+    substituteInPlace $out/bin/mew-run \
+      --replace-fail \
+        'path | mew -e "$@"' \
+        'path | ${placeholder "out"}/bin/mew -e "$@"'
+  '';
+
+  meta = {
+    description = "Efficient dynamic menu for Wayland, an effective port of dmenu to Wayland";
+    homepage = "https://codeberg.org/sewn/mew";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Notarin ];
+    platforms = lib.platforms.linux;
+    mainProgram = "mew";
+  };
+}
