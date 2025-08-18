From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gpgmepp: init at 2.0.0
Date: Mon, 18 Aug 2025 20:29:38 +0000
Message-ID: <434821.patch.9e99013ce0a9@nixpkgs.nixlore.dev>
In-Reply-To: <434821@nixpkgs.nixlore.dev>
References: <434821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434821/commits/9e99013ce0a9d7ca0d057d4eb758204001a6fade
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpgmepp/package.nix | 44 +++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/gp/gpgmepp/package.nix

diff --git a/pkgs/by-name/gp/gpgmepp/package.nix b/pkgs/by-name/gp/gpgmepp/package.nix
new file mode 100644
index 000000000000..5993927a4801
--- /dev/null
+++ b/pkgs/by-name/gp/gpgmepp/package.nix
@@ -0,0 +1,44 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  cmake,
+  gpgme2,
+  libgpg-error,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gpgmepp";
+  version = "2.0.0";
+
+  src = fetchurl {
+    url = "mirror://gnupg/gpgmepp/gpgmepp-${finalAttrs.version}.tar.xz";
+    hash = "sha256-1HlgScBnCKJvMJb3SO8JU0fho8HlcFYXAf6VLD9WU4I=";
+  };
+
+  postPatch = ''
+    # For details see https://github.com/NixOS/nixpkgs/issues/144170
+    substituteInPlace src/gpgmepp.pc.in \
+      --replace-fail "\''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@" "@CMAKE_INSTALL_FULL_INCLUDEDIR@" \
+      --replace-fail "\''${exec_prefix}/@CMAKE_INSTALL_LIBDIR@" "@CMAKE_INSTALL_FULL_LIBDIR@"
+  '';
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    gpgme2
+    libgpg-error
+  ];
+
+  meta = {
+    description = "C++ bindings for GPGME";
+    homepage = "https://gnupg.org/software/gpgme/index.html";
+    changelog = "https://git.gnupg.org/cgi-bin/gitweb.cgi?p=gpgmepp.git;f=NEWS;hb=gpgmepp-${finalAttrs.version}";
+    license = with lib.licenses; [
+      lgpl21
+      gpl2
+    ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ afh ];
+  };
+})
