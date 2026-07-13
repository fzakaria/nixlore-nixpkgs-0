From: "Sebastien Bariteau" <numkem@numkem.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recoll-krunner: init at ${recoll.version}
Date: Mon, 13 Jul 2026 19:15:56 +0000
Message-ID: <541568.patch.b6130279e490@nixpkgs.nixlore.dev>
In-Reply-To: <541568@nixpkgs.nixlore.dev>
References: <541568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541568/commits/b6130279e490d24aba21e000b07d6b5745dae20f
X-GitHub-Login: numkem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/recoll-krunner/package.nix | 39 ++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/re/recoll-krunner/package.nix

diff --git a/pkgs/by-name/re/recoll-krunner/package.nix b/pkgs/by-name/re/recoll-krunner/package.nix
new file mode 100644
index 000000000000..989e4c644836
--- /dev/null
+++ b/pkgs/by-name/re/recoll-krunner/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  kdePackages,
+  recoll,
+  xapian,
+}:
+
+stdenv.mkDerivation {
+  pname = "recoll-krunner";
+  inherit (recoll) src version;
+
+  strictDeps = true;
+  buildInputs = [
+    kdePackages.kio
+    kdePackages.krunner
+    recoll
+    xapian
+  ];
+
+  postPatch = ''
+    cp ./kde/krunner/CMakeLists-KF6.txt ./kde/krunner/CMakeLists.txt
+  '';
+
+  dontWrapQtApps = true;
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeDir = "../kde/krunner";
+
+  __structuredAttrs = true;
+  meta = {
+    inherit (recoll.meta) homepage license;
+    description = "Krunner plugin for recoll";
+    maintainers = with lib.maintainers; [ numkem ];
+    platforms = lib.platforms.linux;
+  };
+}
