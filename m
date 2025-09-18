From: "Jakob Leifhelm" <jakob.leifhelm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elfuck: init at 0.1
Date: Thu, 18 Sep 2025 13:52:16 +0000
Message-ID: <444032.patch.99368bc9924e@nixpkgs.nixlore.dev>
In-Reply-To: <444032@nixpkgs.nixlore.dev>
References: <444032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444032/commits/99368bc9924e23ced8af042f53bc56896dc9306a
X-GitHub-Login: leifhelm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elfuck/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/el/elfuck/package.nix

diff --git a/pkgs/by-name/el/elfuck/package.nix b/pkgs/by-name/el/elfuck/package.nix
new file mode 100644
index 000000000000..1f5377fd3b45
--- /dev/null
+++ b/pkgs/by-name/el/elfuck/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+stdenv.mkDerivation {
+  pname = "elfuck";
+  version = "0.1";
+
+  src = fetchFromGitHub {
+    owner = "timhsutw";
+    repo = "elfuck";
+    rev = "5e60852b1fc2f1b5eb5d8834152eeffd0f8b3597";
+    hash = "sha256-/ZNnuqb9pO+GQcWXSK5lrQY9AcLAMuHWFnFk5Q6yq3c=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp src/elfuck $out/bin
+  '';
+
+  meta = with lib; {
+    description = "ELF packer for i386";
+    downloadPage = "https://github.com/timhsutw/elfuck";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ leifhelm ];
+    mainProgram = "elfuck";
+    platforms = [ "i686-linux" ];
+  };
+}
