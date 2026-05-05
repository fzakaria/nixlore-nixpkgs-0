From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gophernicus: init at 3.1.1
Date: Tue, 05 May 2026 06:05:33 +0000
Message-ID: <516749.patch.025b56219772@nixpkgs.nixlore.dev>
In-Reply-To: <516749@nixpkgs.nixlore.dev>
References: <516749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516749/commits/025b562197723dfdf5716538bc91fefed54e3151
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gophernicus/package.nix | 94 +++++++++++++++++++++++++
 1 file changed, 94 insertions(+)
 create mode 100644 pkgs/by-name/go/gophernicus/package.nix

diff --git a/pkgs/by-name/go/gophernicus/package.nix b/pkgs/by-name/go/gophernicus/package.nix
new file mode 100644
index 000000000000..8d9a259e6f33
--- /dev/null
+++ b/pkgs/by-name/go/gophernicus/package.nix
@@ -0,0 +1,94 @@
+{
+  stdenv,
+  buildPackages,
+  lib,
+  fetchFromGitHub,
+  makeWrapper,
+  coreutils,
+  xinetd,
+  systemdLibs,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
+  xinetdSupport ? lib.meta.availableOn stdenv.hostPlatform xinetd,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "3.1.1";
+  pname = "gophernicus";
+
+  src = fetchFromGitHub {
+    owner = "gophernicus";
+    repo = "gophernicus";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-P0LmdJsWWyOfIXzLoEcbxnHYIW8lRLoa4u/cVvrjZWg=";
+  };
+
+  env = lib.optionalAttrs (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) {
+    HOSTCC = "${buildPackages.stdenv.cc}/bin/cc";
+    CC = "${stdenv.cc.targetPrefix}cc";
+  };
+
+  dontAddStaticConfigureFlags = true;
+  configurePlatforms = [ ];
+  configureFlags =
+    let
+      listeners =
+        lib.optional stdenv.hostPlatform.isDarwin "mac"
+        ++ lib.optional systemdSupport "systemd"
+        ++ lib.optional xinetdSupport "xinetd";
+    in
+    [
+      "--listener=${builtins.concatStringsSep "," listeners}"
+      "--gopherroot=$(out)/srv/gopher"
+      "--os=${
+        if stdenv.hostPlatform.isDarwin then
+          "mac"
+        else if stdenv.hostPlatform.isLinux then
+          "linux"
+        else if stdenv.hostPlatform.isBSD then
+          "freebsd"
+        else
+          "autodetected"
+      }"
+    ];
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildInputs = [
+    coreutils
+  ];
+
+  postPatch = ''
+    sed -e 's,init/$(PLIST).*,-D init/$(PLIST) $(DESTDIR)$(out)/Library/LaunchDaemons/$(PLIST),' \
+        -e '/etc\/xinetd.d/d' \
+        -e '/$(DESTDIR)$(ROOT)/d' \
+        -e 's,-T init/$(NAME).xinetd.*,-D init/$(NAME).xinetd $(DESTDIR)$(out)$(XINETD)/$(NAME).xinetd,' \
+        -e 's,$(INSTALL) -s,$(INSTALL) -s --strip-program=${stdenv.cc.targetPrefix}strip,' \
+        -i Makefile.in
+    sed -E -e 's,@(SYSCONF|SYSTEMD|DEFAULT)@,${placeholder "out"}/etc/\L\1,' \
+        -i Makefile.in
+
+    sed -e 's,/usr/local/sbin,${placeholder "out"}/bin,' \
+        -e 's,-r/Library/GopherServer,-r/srv/gopher,' \
+        -e '/-h@HOSTNAME@/d' \
+        -i init/org.gophernicus.server.plist.in
+    sed -e 's/-h @HOSTNAME@ //' \
+        -i init/gophernicus.env.in
+    sed -e 's,-r/var/gopher.*,-r/srv/gopher,' \
+        -i init/gophernicus.xinetd.in
+  '';
+
+  postInstall = ''
+    wrapProgram $out/sbin/gophernicus --run 'export HOSTNAME="$(${lib.getExe' coreutils "uname"} -n)"'
+  '';
+
+  meta = {
+    description = "Small and secure Gopher server";
+    homepage = "https://www.gophernicus.org/";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ feyorsh ];
+    mainProgram = "gophernicus";
+  };
+})
