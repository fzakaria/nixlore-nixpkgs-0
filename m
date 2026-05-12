From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notekit: init at 0-unstable-2026-01-28
Date: Tue, 12 May 2026 11:58:09 +0000
Message-ID: <519400.patch.08b93d8f99e9@nixpkgs.nixlore.dev>
In-Reply-To: <519400@nixpkgs.nixlore.dev>
References: <519400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519400/commits/08b93d8f99e90636eeaad3f8f28a9de78183ba12
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expose the missing private pkg-config dependencies from the GTK and GtkSourceView metadata chains under strictDeps. Declare libxtst for the project’s explicit pkg-config check. Enable structured attributes to satisfy nixpkgs-vet. The libselinux/util-linux dependency set limits supported systems to Linux.

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/no/notekit/package.nix | 84 +++++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/no/notekit/package.nix

diff --git a/pkgs/by-name/no/notekit/package.nix b/pkgs/by-name/no/notekit/package.nix
new file mode 100644
index 000000000000..bb094ff6fec3
--- /dev/null
+++ b/pkgs/by-name/no/notekit/package.nix
@@ -0,0 +1,84 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  wrapGAppsHook3,
+  pkg-config,
+  lib,
+  cmake,
+  u-config,
+  gtkmm3,
+  gtksourceviewmm,
+  gtksourceview3,
+  jsoncpp,
+  libsysprof-capture,
+  libselinux,
+  libsepol,
+  libdatrie,
+  libthai,
+  libxml2,
+  libxkbcommon,
+  libepoxy,
+  libxdmcp,
+  libxtst,
+  systemdLibs,
+  pcre2,
+  util-linuxMinimal,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "notekit";
+  version = "0-unstable-2026-01-28";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "blackhole89";
+    repo = "${finalAttrs.pname}";
+    rev = "f53fa3b999cdd7a5efe264301eaadfdb7e969553";
+    sha256 = "sha256-lXCwvDw7j7mPryqN7OI7jkneuBoNoLbNUP+Vm/q32RI=";
+  };
+
+  cmakeFlags = [
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ];
+
+  nativeBuildInputs = [
+    u-config
+    cmake
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtkmm3
+    gtksourceviewmm
+    jsoncpp
+    gtksourceview3
+    libsysprof-capture # needed by glib's pkg-config metadata
+    # GTK's pkg-config Requires.private graph isn't propagated fully when
+    # strictDeps is enabled, so these providers must be visible explicitly.
+    libselinux # required by gio's pkg-config metadata
+    libsepol # required by libselinux's pkg-config metadata
+    pcre2 # needed by glib's pkg-config metadata
+    util-linuxMinimal # needed by glib's libmount pkg-config requirement
+    libthai # required by pango's pkg-config metadata
+    libdatrie # required by libthai's pkg-config metadata
+    libxml2 # required by gtksourceview's pkg-config metadata
+    libxtst # required by Notekit's CMake pkg-config check
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libxkbcommon # required by gtk's pkg-config metadata
+    libepoxy # required by gtk's pkg-config metadata
+    libxdmcp # required by xcb's pkg-config metadata
+    systemdLibs # required by dbus's pkg-config metadata
+  ];
+
+  meta = {
+    homepage = "https://github.com/blackhole89/${finalAttrs.pname}";
+    description = "Hierarchical markdown notetaking application with tablet support";
+    maintainers = [ lib.maintainers.philocalyst ];
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+  };
+})
