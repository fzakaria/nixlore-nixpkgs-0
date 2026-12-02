From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logwatch: init at 7.15
Date: Wed, 02 Dec 2026 22:41:13 +0000
Message-ID: <596837.patch.805b1b7e1b98@nixpkgs.nixlore.dev>
In-Reply-To: <596837@nixpkgs.nixlore.dev>
References: <596837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596837/commits/805b1b7e1b9889d612bab4b9a77e6c032a73e7b7
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/logwatch/package.nix | 95 ++++++++++++++++++++++++++++
 1 file changed, 95 insertions(+)
 create mode 100644 pkgs/by-name/lo/logwatch/package.nix

diff --git a/pkgs/by-name/lo/logwatch/package.nix b/pkgs/by-name/lo/logwatch/package.nix
new file mode 100644
index 000000000000..643b7e91603d
--- /dev/null
+++ b/pkgs/by-name/lo/logwatch/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  installShellFiles,
+  perl,
+  coreutils,
+  gzip,
+  bzip2,
+  xz,
+  systemd,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "logwatch";
+  version = "7.15";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/logwatch/logwatch-${finalAttrs.version}/logwatch-${finalAttrs.version}.tar.gz";
+    hash = "sha256-WRN4PVL+AqGP15as7iM17spDyxfpE+yjPi8hHmTy/Ns=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    installShellFiles
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    base=$out/share/logwatch
+
+    install -d $base/{dist.conf,default.conf}/{logfiles,services} $base/default.conf/html \
+      $base/scripts/{logfiles,services,shared} $base/lib
+
+    install -m644 README HOWTO-Customize-LogWatch -t $base
+    install -m644 conf/*.conf -t $base/default.conf
+    install -m644 conf/logfiles/* -t $base/default.conf/logfiles
+    install -m644 conf/services/* -t $base/default.conf/services
+    install -m644 conf/html/* -t $base/default.conf/html
+    install -m755 scripts/logwatch.pl -t $base/scripts
+    for d in scripts/logfiles/*; do
+      install -Dm644 $d/* -t $base/$d
+    done
+    install -m644 scripts/shared/* -t $base/scripts/shared
+    install -m644 scripts/services/* -t $base/scripts/services
+    install -m644 lib/* -t $base/lib
+
+    substituteInPlace $base/scripts/logwatch.pl \
+      --replace-fail '"/usr/share/logwatch"' "\"$base\"" \
+      --replace-fail '"/var/cache/logwatch"' "\$ENV{'TMPDIR'} // \"/tmp\""
+
+    makeWrapper ${lib.getExe perl} $out/bin/logwatch \
+      --add-flags $base/scripts/logwatch.pl \
+      --prefix PATH : ${
+        lib.makeBinPath (
+          [
+            coreutils
+            gzip
+            bzip2
+            xz
+          ]
+          ++ lib.optional stdenv.hostPlatform.isLinux systemd
+        )
+      }
+
+    installManPage logwatch.8 logwatch.conf.5 ignore.conf.5 override.conf.5
+
+    install -Dm644 scheduler/logwatch.{service,timer} -t $out/lib/systemd/system
+    substituteInPlace $out/lib/systemd/system/logwatch.service \
+      --replace-fail /usr/bin/logwatch $out/bin/logwatch
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Customizable log analysis system that reports on system logs";
+    homepage = "https://sourceforge.net/projects/logwatch/";
+    mainProgram = "logwatch";
+    license = with lib.licenses; [ mit ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
