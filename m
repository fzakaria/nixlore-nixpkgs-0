From: "Brian McGillion" <bmg.avoin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swtpm: fix cross-compilation
Date: Tue, 28 Jul 2026 05:43:55 +0000
Message-ID: <546557.patch.a12482ee8190@nixpkgs.nixlore.dev>
In-Reply-To: <546557@nixpkgs.nixlore.dev>
References: <546557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546557/commits/a12482ee8190257fe1d207c193b5880f7f6fec69
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

configure.ac probes for the openssl CLI:

    AC_CHECK_PROG([OPENSSL_CLITOOL], [openssl], [yes], [no])
    AS_IF([test "$OPENSSL_CLITOOL" != "yes"],
        [AC_MSG_ERROR("Could not find openssl tool. Is openssl installed?")])

swtpm gained this check when it switched its local CA from the gnutls
certtool to the openssl CLI in 0.10.1-unstable-2026-05-21.

openssl is currently only in buildInputs, for the library. Natively that
happens to satisfy the probe as well, since build == host means the
buildInputs bin dirs land on PATH anyway, but when cross-compiling they go
to HOST_PATH instead and configure aborts:

    configure: error: "Could not find openssl tool. Is openssl installed?"

Add openssl to nativeBuildInputs so the build-platform CLI is on PATH. The
probe is only a presence test -- the path baked into swtpm_localca is
already substituted to the host openssl via lib.getExe -- so this does not
change what the built package runs.

Tested with `nix build -f . pkgsCross.aarch64-multiplatform.swtpm`, which
fails on master and succeeds with this change.

Signed-off-by: Brian McGillion <bmg.avoin@gmail.com>
---
 pkgs/by-name/sw/swtpm/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sw/swtpm/package.nix b/pkgs/by-name/sw/swtpm/package.nix
index ffa3d5760e31..6fce8b666fb0 100644
--- a/pkgs/by-name/sw/swtpm/package.nix
+++ b/pkgs/by-name/sw/swtpm/package.nix
@@ -46,6 +46,11 @@ stdenv.mkDerivation (finalAttrs: {
     python3
     autoreconfHook
     makeWrapper
+    # configure.ac does AC_CHECK_PROG([OPENSSL_CLITOOL], [openssl], ...) and
+    # errors out when the tool is not on PATH. openssl is in buildInputs for
+    # the library, which puts its bin dir on PATH only when build == host, so
+    # the check fails when cross-compiling.
+    openssl
   ];
 
   nativeCheckInputs = [
