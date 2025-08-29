From: "David Guibert" <david.guibert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] upmpdcli: init at 1.9.17
Date: Fri, 29 Aug 2025 10:16:53 +0000
Message-ID: <438210.patch.be7172b965c1@nixpkgs.nixlore.dev>
In-Reply-To: <438210@nixpkgs.nixlore.dev>
References: <438210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438210/commits/be7172b965c1d418f682dd4b4ca95da01cae6bb0
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upmpdcli/package.nix | 82 ++++++++++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/up/upmpdcli/package.nix

diff --git a/pkgs/by-name/up/upmpdcli/package.nix b/pkgs/by-name/up/upmpdcli/package.nix
new file mode 100644
index 000000000000..943f577e3e60
--- /dev/null
+++ b/pkgs/by-name/up/upmpdcli/package.nix
@@ -0,0 +1,82 @@
+{
+  fetchgit,
+  stdenv,
+  lib,
+  meson,
+  cmake,
+  ninja,
+  pkg-config,
+  libupnpp,
+  libnpupnp,
+  curl,
+  expat,
+  libmpdclient,
+  libmicrohttpd,
+  jsoncpp,
+  makeWrapper,
+  python3,
+  recoll,
+}:
+
+let
+  mutagen' = python3.pkgs.mutagen;
+in
+
+stdenv.mkDerivation rec {
+  pname = "upmpdcli";
+  version = "1.9.17";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchgit {
+    url = "https://framagit.org/medoc92/upmpdcli.git";
+    rev = "upmpdcli-v${version}";
+    hash = "sha256-GwQGYYI7IYrxBk7D+mHw2nUth5gkWi+nrwwASQBNlGM=";
+  };
+
+  patchPhase = ''
+    sed -i -e "s@install_dir: '/etc'@install_dir: get_option('datadir') / 'etc'@" meson.build
+    sed -i -e 's@''${DESTDIR}@'$out'@' tools/installconfig.sh
+  '';
+
+  nativeBuildInputs = [
+    meson
+    cmake
+    ninja
+    pkg-config
+    python3
+    makeWrapper
+  ];
+
+  buildInputs = [
+    libupnpp
+    libnpupnp
+    curl
+    expat
+    libmpdclient
+    libmicrohttpd
+    jsoncpp
+  ];
+
+  enableParallelBuilding = true;
+
+  preInstall = ''
+    mkdir -p $out/etc
+  '';
+
+  postInstall = ''
+    patchShebangs $out
+    wrapProgram $out/share/upmpdcli/cdplugins/uprcl/uprcl-app.py \
+      --prefix PYTHONPATH : $out/share/upmpdcli/cdplugins/uprcl:$out/share/upmpdcli/cdplugins/pycommon:${recoll}/${python3.sitePackages}:${mutagen'}/${python3.sitePackages}
+  '';
+
+  meta = {
+    description = "UPnP renderer front-end for MPD";
+
+    license = "BSD-style";
+
+    homepage = "https://www.lesbonscomptes.com/upmpdcli";
+    platforms = lib.platforms.unix;
+  };
+}
