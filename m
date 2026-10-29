From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] libpkg-config: init at 0.1.4
Date: Thu, 29 Oct 2026 06:09:14 +0000
Message-ID: <580394.patch.478f9fd8e5fd@nixpkgs.nixlore.dev>
In-Reply-To: <580394@nixpkgs.nixlore.dev>
References: <580394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580394/commits/478f9fd8e5fdbb57d2e0cbec4690199ac3dbdae1
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpkg-config/package.nix | 49 +++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/li/libpkg-config/package.nix

diff --git a/pkgs/by-name/li/libpkg-config/package.nix b/pkgs/by-name/li/libpkg-config/package.nix
new file mode 100644
index 000000000000..682174835d81
--- /dev/null
+++ b/pkgs/by-name/li/libpkg-config/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  # Dependency of build2, so we must break cycle for this
+  build2-bootstrap,
+  darwin,
+  fetchurl,
+  enableShared ? !stdenv.hostPlatform.isStatic,
+  enableStatic ? !enableShared,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libpkg-config";
+  version = "0.1.4";
+
+  src = fetchurl {
+    url = "https://pkg.cppget.org/1/alpha/libpkg-config/libpkg-config-${finalAttrs.version}.tar.gz";
+    hash = "sha256-1WhB2D1W/piNU8dJB0V37ZiOU6CWneapq4mqS5ypoN0=";
+  };
+
+  nativeBuildInputs = [
+    build2-bootstrap
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.DarwinTools
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  # Should be true for anything built with build2,
+  # but especially important when bootstrapping
+  disallowedReferences = [ build2-bootstrap ];
+
+  build2ConfigureFlags = [
+    "config.bin.lib=${build2-bootstrap.configSharedStatic enableShared enableStatic}"
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Fork of libpkgconf for build2";
+    homepage = "https://build2.org/";
+    downloadPage = "https://github.com/build2/libpkg-config";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ tmarkus ];
+    platforms = lib.platforms.all;
+  };
+})
