From: "cedric-star" <cdrc.wnsch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ap-visual-sorting: init at 1.0.0
Date: Fri, 20 Feb 2026 09:26:29 +0000
Message-ID: <492414.patch.8ed46a2fae51@nixpkgs.nixlore.dev>
In-Reply-To: <492414@nixpkgs.nixlore.dev>
References: <492414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492414/commits/8ed46a2fae51119de15e7613255749406e98976e
X-GitHub-Login: cedric-star
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/ap-visual-sorting/default.nix | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ap/ap-visual-sorting/default.nix

diff --git a/pkgs/by-name/ap/ap-visual-sorting/default.nix b/pkgs/by-name/ap/ap-visual-sorting/default.nix
new file mode 100644
index 000000000000..9916b16a8920
--- /dev/null
+++ b/pkgs/by-name/ap/ap-visual-sorting/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, gcc
+, glibc.dev
+, stdenv.cc.libc 
+, raylib 
+# weitere Dependencies hier
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ap-visual-sorting";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "cedric-star";
+    repo = "ap-visual-sorting";
+    rev = "main";
+    hash = "sha256-0zzq0zybv9vjsvjl1hcnxw19smnb76ldiz2jj9h5v06nzrpf8yi0="; # wird berechnet
+  };
+
+  buildInputs = with pkgs; [
+    glibc.dev 
+    stdenv.cc.libc
+    raylib
+  ];
+
+  nativeBuildInputs = with pkgs; [
+    gcc
+  ];
+
+  buildPhase = ''
+    make
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp MySorter $out/bin/ap-visual-sorting
+  '';
+
+  meta = with pkgs.lib; {
+    description = "Visualize Sorting Algorithms written in C (testet only for x86_64-linux)";
+    homepage = "https://github.com/cedric-star/ap-visual-sorting";
+    license = licenses.mit; # oder passende Lizenz
+    maintainers = with maintainers; [ cedric-star ];
+    platforms = platforms.all;
+  };
+}
\ No newline at end of file
