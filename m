From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] seafile-server: init at 13.0.28
Date: Sun, 24 May 2026 00:15:21 +0000
Message-ID: <523494.patch.89f502671a44@nixpkgs.nixlore.dev>
In-Reply-To: <523494@nixpkgs.nixlore.dev>
References: <523494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523494/commits/89f502671a442f0d180fd8cb7ea8a61341521f89
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

includes libevhtp

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/se/seafile-server/libevhtp.nix |  43 ++++++++
 pkgs/by-name/se/seafile-server/package.nix  | 114 ++++++++++++++++++++
 2 files changed, 157 insertions(+)
 create mode 100644 pkgs/by-name/se/seafile-server/libevhtp.nix
 create mode 100644 pkgs/by-name/se/seafile-server/package.nix

diff --git a/pkgs/by-name/se/seafile-server/libevhtp.nix b/pkgs/by-name/se/seafile-server/libevhtp.nix
new file mode 100644
index 000000000000..eae6426225c6
--- /dev/null
+++ b/pkgs/by-name/se/seafile-server/libevhtp.nix
@@ -0,0 +1,43 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  libevent,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libevhtp";
+  version = "0-unstable-2021-04-28";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "haiwen";
+    repo = "libevhtp";
+    rev = "18c649203f009ef1d77d6f8301eba09af3777adf";
+    hash = "sha256-LcZu46NxY7rJNMNqo3/x7SMGExL7OTjvXxI5KjyTwOU=";
+  };
+
+  # This fork vendors an old oniguruma whose unprototyped function pointers
+  # fail to compile under GCC's default gnu23 mode.
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ libevent ];
+
+  cmakeFlags = [
+    "-DEVHTP_DISABLE_SSL=ON"
+    "-DEVHTP_BUILD_SHARED=ON"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ];
+
+  meta = with lib; {
+    description = "Create extremely-fast and secure embedded HTTP servers with ease";
+    homepage = "https://github.com/criticalstack/libevhtp";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ philocalyst ];
+  };
+})
diff --git a/pkgs/by-name/se/seafile-server/package.nix b/pkgs/by-name/se/seafile-server/package.nix
new file mode 100644
index 000000000000..e887e642f4d1
--- /dev/null
+++ b/pkgs/by-name/se/seafile-server/package.nix
@@ -0,0 +1,114 @@
+{
+  stdenv,
+  lib,
+  callPackage,
+  fetchFromGitHub,
+  fetchpatch,
+  pkg-config,
+  python3,
+  autoreconfHook,
+  libuuid,
+  libmysqlclient,
+  sqlite,
+  glib,
+  libevent,
+  libsearpc,
+  openssl,
+  fuse,
+  libarchive,
+  libjwt,
+  libargon2,
+  curl,
+  which,
+  vala,
+  oniguruma,
+  hiredis,
+  jansson,
+  nixosTests,
+}:
+
+let
+  # seafile-server requires a specific haiwen fork of libevhtp that contains
+  # patches not upstreamed to the original project.
+  libevhtp = callPackage ./libevhtp.nix { };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "seafile-server";
+  version = "13.0.28";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "haiwen";
+    repo = "seafile-server";
+    # Using a fixed revision because upstream may re-tag releases.
+    rev = "7d42eca3c511a30cc0e7ceab57ef7d1a188ba1f4";
+    hash = "sha256-ZGXXcX3O/sZIVgR4BSMrqh+zwkK6Ei44M915w5w+HJw=";
+  };
+
+  # clang 15+ and GCC 14+ treat incompatible function pointer casts in the
+  # evhtp callback API as errors
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17 -Wno-incompatible-function-pointer-types";
+
+  patches = [
+    # seaf_delete_repo_tokens declared in seaf-utils.h but not included in fsck.c.
+    (fetchpatch {
+      url = "https://github.com/haiwen/seafile-server/commit/a04c027917c0f5efbb12bec563ec5469c7d3eb86.patch";
+      hash = "sha256-ziIrtiwRq87J7EP/Qn8l+RMZ5JVzTHObJuc82oyxDYc=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    python3
+    libsearpc
+    vala
+    which
+  ];
+
+  buildInputs = [
+    libuuid
+    libmysqlclient
+    sqlite
+    glib
+    libsearpc
+    libevent
+    python3
+    fuse
+    libarchive
+    libjwt
+    libargon2
+    libevhtp
+    oniguruma
+    hiredis
+    jansson
+    curl
+    openssl
+  ];
+
+  postPatch = ''
+    # lib/Makefile.am has a BSD-sed in-place call; replace with GNU sed syntax
+    substituteInPlace lib/Makefile.am \
+      --replace-fail "sed -i ''' -e" "sed -i -e"
+  '';
+
+  postInstall = ''
+    mkdir -p $out/share/seafile/sql
+    cp -r scripts/sql $out/share/seafile
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests) seafile;
+  };
+
+  meta = {
+    description = "File syncing and sharing software with file encryption and group sharing";
+    homepage = "https://github.com/haiwen/seafile-server";
+    license = lib.licenses.agpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ philocalyst ];
+    mainProgram = "seaf-server";
+  };
+})
