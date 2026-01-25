From: "Anakin Childerhose" <anakin@childerhose.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kconfig-language-server: add package
Date: Sun, 25 Jan 2026 14:46:49 +0000
Message-ID: <483658.patch.6c24adb785c1@nixpkgs.nixlore.dev>
In-Reply-To: <483658@nixpkgs.nixlore.dev>
References: <483658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483658/commits/6c24adb785c1410507a343e09a8a06c2472699af
X-GitHub-Login: anakin4747
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kc/kconfig-language-server/package.nix    | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/kc/kconfig-language-server/package.nix

diff --git a/pkgs/by-name/kc/kconfig-language-server/package.nix b/pkgs/by-name/kc/kconfig-language-server/package.nix
new file mode 100644
index 000000000000..91e54ecbcc24
--- /dev/null
+++ b/pkgs/by-name/kc/kconfig-language-server/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gawk,
+  gnused,
+  jq,
+  ripgrep,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "kconfig-language-server";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "anakin4747";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-c6GeIRMyXUkJ/Mffq0wM6ARVP3fLQdVLVVCvaLiqpqg=";
+  };
+
+  propagatedBuildInputs = [
+    gawk
+    gnused
+    jq
+    ripgrep
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    make install DESTDIR=$out PREFIX=
+  '';
+
+  meta = with lib; {
+    description = "Language server for the Kernel configuration language used in Linux, U-boot, Zephyr, and coreboot";
+    homepage = "https://github.com/${src.owner}/${src.repo}";
+    license = licenses.gpl2;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.anakin4747 ];
+    mainProgram = pname;
+  };
+}
