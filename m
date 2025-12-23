From: "Tyler Cook" <10459406+cilki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] crosstool-ng: init at 1.28.0
Date: Tue, 23 Dec 2025 02:56:24 +0000
Message-ID: <473480.patch.b6b2eb5b5727@nixpkgs.nixlore.dev>
In-Reply-To: <473480@nixpkgs.nixlore.dev>
References: <473480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473480/commits/b6b2eb5b5727bf997a2da4b8f303ef87794b8a96
X-GitHub-Login: cilki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crosstool-ng/package.nix | 68 ++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/cr/crosstool-ng/package.nix

diff --git a/pkgs/by-name/cr/crosstool-ng/package.nix b/pkgs/by-name/cr/crosstool-ng/package.nix
new file mode 100644
index 000000000000..d67126b38811
--- /dev/null
+++ b/pkgs/by-name/cr/crosstool-ng/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  binutils,
+  bison,
+  flex,
+  help2man,
+  libtool,
+  makeWrapper,
+  ncurses,
+  automake,
+  autoconf,
+  python3,
+  texinfo,
+  unzip,
+  wget,
+  which,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "crosstool-ng";
+  version = "1.28.0";
+
+  src = fetchurl {
+    url = "https://github.com/crosstool-ng/crosstool-ng/releases/download/crosstool-ng-${finalAttrs.version}/crosstool-ng-${finalAttrs.version}.tar.xz";
+    hash = "sha256-V1DimivaXNjWeQBZJXaxZwoZh6Tc1eT2vq4JE4ofVpk=";
+  };
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    bison
+    flex
+    help2man
+    libtool
+    makeWrapper
+    texinfo
+  ];
+
+  buildInputs = [
+    binutils
+    ncurses
+    python3
+    unzip
+    wget
+    which
+  ];
+
+  preConfigure = ''
+    patchShebangs .
+    ./bootstrap
+  '';
+
+  # binutils interfere with code signing on darwin
+  dontStrip = stdenv.hostPlatform.isDarwin;
+
+  meta = {
+    homepage = "https://crosstool-ng.github.io/";
+    description = "Versatile (cross-)toolchain generator";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [
+      jiegec
+      cilki
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
