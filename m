From: "Valter Nazianzeno" <manipuladordedados@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tocaia: init at 0.9.0
Date: Thu, 16 Oct 2025 05:41:11 +0000
Message-ID: <452481.patch.89a6070021e9@nixpkgs.nixlore.dev>
In-Reply-To: <452481@nixpkgs.nixlore.dev>
References: <452481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452481/commits/89a6070021e9167967ba54c94eb8d46f5a833022
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tocaia/package.nix | 33 ++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/to/tocaia/package.nix

diff --git a/pkgs/by-name/to/tocaia/package.nix b/pkgs/by-name/to/tocaia/package.nix
new file mode 100644
index 000000000000..fbb881168738
--- /dev/null
+++ b/pkgs/by-name/to/tocaia/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "tocaia";
+  version = "0.9.0";
+
+  src = fetchgit {
+    url = "https://github.com/manipuladordedados/tocaia.git";
+    rev = "refs/tags/${version}";
+    sha256 = "sha256-Np+Awn5KGoAbeoUEkcAeVwnNCqI2Iy+19Zj1RkNfgXU=";
+  };
+
+  buildPhase = ''
+    make
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -a tocaia $out/bin
+  '';
+
+  meta = with lib; {
+    description = "Portable TUI Gopher client written in C89 for POSIX systems";
+    homepage = "https://github.com/manipuladordedados/tocaia";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ manipuladordedados ];
+    platforms = platforms.unix;
+  };
+}
