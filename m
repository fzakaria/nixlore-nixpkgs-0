From: "Reylak" <ANGULO18112008@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] packaged sgnotes
Date: Sun, 26 Oct 2025 22:55:44 +0000
Message-ID: <456028.patch.4a6caba3f930@nixpkgs.nixlore.dev>
In-Reply-To: <456028@nixpkgs.nixlore.dev>
References: <456028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456028/commits/4a6caba3f930ce15c84be4e1fd310d4fe447b0ef
X-GitHub-Login: Reylak-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sg/sgnotes/package.nix | 43 +++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/sg/sgnotes/package.nix

diff --git a/pkgs/by-name/sg/sgnotes/package.nix b/pkgs/by-name/sg/sgnotes/package.nix
new file mode 100644
index 000000000000..3433793837fe
--- /dev/null
+++ b/pkgs/by-name/sg/sgnotes/package.nix
@@ -0,0 +1,43 @@
+{
+  stdenv,
+  fetchFromGitea,
+  lib,
+  pkgs,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sgnotes";
+  version = "1.1";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "ItsZariep";
+    repo = "SGNotes";
+    rev = finalAttrs.version;
+    hash = "sha256-WpQOtjPICbVB3TLSKXLa/7uw8rsWhBz4pljhTxWxLkw=";
+  };
+
+  nativeBuildInputs = [ pkgs.pkg-config ];
+  buildInputs = [
+    pkgs.gtk3
+    pkgs.gtksourceview4
+  ];
+
+  buildPhase = ''
+    cd src
+    ${pkgs.gnumake}/bin/make SHELL=${pkgs.bash}/bin/bash
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp sgnotes $out/bin
+  '';
+
+  meta = {
+    description = "Simple GTK Notes App";
+    homepage = "https://codeberg.org/ItsZariep/SGNotes";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ reylak ];
+    mainProgram = "sgnotes";
+  };
+})
