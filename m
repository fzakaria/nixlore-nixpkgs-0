From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pam_xdg: init at 0.8.5
Date: Fri, 06 Feb 2026 21:23:00 +0000
Message-ID: <487757.patch.8c25f04fe75e@nixpkgs.nixlore.dev>
In-Reply-To: <487757@nixpkgs.nixlore.dev>
References: <487757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487757/commits/8c25f04fe75eece3adabb272d0f3c84d17ef8f15
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pam_xdg/package.nix | 37 +++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/pa/pam_xdg/package.nix

diff --git a/pkgs/by-name/pa/pam_xdg/package.nix b/pkgs/by-name/pa/pam_xdg/package.nix
new file mode 100644
index 000000000000..f701edfc67d7
--- /dev/null
+++ b/pkgs/by-name/pa/pam_xdg/package.nix
@@ -0,0 +1,37 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  pam,
+  coreutils,
+}:
+stdenv.mkDerivation rec {
+  pname = "pam_xdg";
+  version = "0.8.5";
+
+  src = fetchurl {
+    url = "https://ftp.sdaoden.eu/pam_xdg-${version}.tar.gz";
+    sha256 = "sha256-o4Fol6LouBQVLiGMAszEB+zBkBj8C1xMp057AvH3nl4=";
+  };
+
+  buildInputs = [
+    pam
+  ];
+
+  postPatch = ''
+    substituteInPlace pam_xdg.c \
+      --replace-fail '"/usr/bin/rm"' '"${coreutils}/bin/rm"'
+  '';
+
+  makeFlags = [
+    "PREFIX=$(out)"
+  ];
+
+  meta = {
+    homepage = "https://www.sdaoden.eu/code-pam_xdg.html";
+    description = "PAM module that manages XDG Base Directories";
+    license = lib.licenses.isc;
+    platforms = lib.platforms.unix;
+    maintainers = with lib; [ maintainers.aanderse ];
+  };
+}
