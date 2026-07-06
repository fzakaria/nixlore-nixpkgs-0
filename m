From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gssproxy: init at 0.9.2
Date: Mon, 06 Jul 2026 15:53:56 +0000
Message-ID: <538996.patch.05c56af29364@nixpkgs.nixlore.dev>
In-Reply-To: <538996@nixpkgs.nixlore.dev>
References: <538996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538996/commits/05c56af293649d1c510e2bf8a0e5058837e99b16
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gssproxy/package.nix | 84 ++++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/gs/gssproxy/package.nix

diff --git a/pkgs/by-name/gs/gssproxy/package.nix b/pkgs/by-name/gs/gssproxy/package.nix
new file mode 100644
index 000000000000..cb8cc73ab931
--- /dev/null
+++ b/pkgs/by-name/gs/gssproxy/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  nix-update-script,
+  pkg-config,
+  ding-libs,
+  krb5,
+  libverto,
+  popt,
+  libxml2,
+  libxslt,
+  docbook-xsl-nons,
+  docbook_xml_dtd_44,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gssproxy";
+  version = "0.9.2";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "gssapi";
+    repo = "gssproxy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RcT1ge/XxhTaT9hrvcHElAEAbvOtjqep3kdEw5e7WZY=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    docbook-xsl-nons
+    docbook_xml_dtd_44
+    libxml2
+    libxslt
+    pkg-config
+  ];
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  makeFlags = [
+    "SGML_CATALOG_FILES=${docbook-xsl-nons}/xml/xsl/docbook/catalog.xml ${docbook_xml_dtd_44}/xml/dtd/docbook/catalog.xml"
+    "VERTO_CFLAGS=${libverto}/include"
+    "VERTO_LIBS=${libverto}/lib/libverto.so"
+  ];
+
+  postInstall = ''
+    find $out -type d -empty -delete
+  '';
+
+  buildInputs = [
+    ding-libs
+    krb5
+    libverto
+    popt
+  ];
+
+  configureFlags = [
+    "--with-pubconf-path=${placeholder "out"}/etc/gssproxy"
+    "--with-initscript=none"
+    "--without-selinux"
+    # Use REMOTE_FIRST behavior: try gssproxy daemon first, fall back to local credentials
+    "--with-gpp-default-behavior=REMOTE_FIRST"
+    "--with-xml-catalog-path=${docbook-xsl-nons}/xml/xsl/docbook/catalog.xml"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "GSS-API proxy client library for credential isolation";
+    homepage = "https://github.com/gssapi/gssproxy";
+    changelog = "https://github.com/gssapi/gssproxy/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+    mainProgram = "gssproxy";
+    platforms = lib.platforms.all;
+  };
+})
