From: "Andres Gongora" <mail@andresgongora.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wxmp3gain: init at 4.2
Date: Mon, 19 Jan 2026 14:43:46 +0000
Message-ID: <481646.patch.152b13c30580@nixpkgs.nixlore.dev>
In-Reply-To: <481646@nixpkgs.nixlore.dev>
References: <481646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481646/commits/152b13c305806ec012e2a9752e43634b9b2a8c1c
X-GitHub-Login: andresgongora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Andres Gongora <mail@andresgongora.com>
---
 pkgs/by-name/wx/wxmp3gain/package.nix | 50 +++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/wx/wxmp3gain/package.nix

diff --git a/pkgs/by-name/wx/wxmp3gain/package.nix b/pkgs/by-name/wx/wxmp3gain/package.nix
new file mode 100644
index 000000000000..49c07910810b
--- /dev/null
+++ b/pkgs/by-name/wx/wxmp3gain/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  gettext,
+  wxGTK32,
+  mp3gain,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wxmp3gain";
+  version = "4.2";
+
+  src = fetchFromGitHub {
+    owner = "cfgnunes";
+    repo = "wxmp3gain";
+    rev = version;
+    hash = "sha256-264HSGJXXt27ZiiDUsIIjCuU2WFB0sEkwnglTH5xXww=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    gettext
+  ];
+
+  buildInputs = [
+    wxGTK32
+    mp3gain
+  ];
+
+  postInstall = ''
+    # Make data/ reachable next to the binary as expected by getDataDir()
+    ln -s ../share/wxmp3gain/data $out/bin/data
+  '';
+
+  meta = {
+    description = "Free front-end for the MP3gain";
+    longDescription = ''
+      wxMP3gain is a free front-end for MP3gain, providing a graphical
+      interface to analyze and adjust the volume of MP3 files without
+      re-encoding.
+    '';
+    homepage = "https://github.com/cfgnunes/wxmp3gain";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+    mainProgram = "wxmp3gain";
+  };
+}
