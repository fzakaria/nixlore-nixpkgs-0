From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openssl: fall back to the default profile CA bundle
Date: Sun, 04 Oct 2026 20:06:35 +0000
Message-ID: <570263.patch.7009389f570c@nixpkgs.nixlore.dev>
In-Reply-To: <570263@nixpkgs.nixlore.dev>
References: <570263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570263/commits/7009389f570ce3da28ddecd224267e925517a81d
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prefer the system bundle on Linux and Darwin. Fall back to the default
Nix profile only when it is absent, preserving explicit overrides and
failures for unusable system bundles.

This lets Git find the nix-darwin bundle when sudo clears
NIX_SSL_CERT_FILE. Add Linux VM coverage for bundle selection and
override precedence.

This should render hacks like github.com/nix-darwin/nix-darwin/pull/1868
unnecessary.

Assisted-by: Codex, GPT-6.1-Sol medium
---
 .../3.5/use-etc-ssl-certs-darwin.patch        |  13 --
 .../openssl/3.5/use-etc-ssl-certs.patch       |  23 +++
 .../development/libraries/openssl/default.nix |  30 ++--
 .../openssl/tests/certificate-discovery.nix   | 144 ++++++++++++++++++
 4 files changed, 182 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/development/libraries/openssl/3.5/use-etc-ssl-certs-darwin.patch
 create mode 100644 pkgs/development/libraries/openssl/tests/certificate-discovery.nix

diff --git a/pkgs/development/libraries/openssl/3.5/use-etc-ssl-certs-darwin.patch b/pkgs/development/libraries/openssl/3.5/use-etc-ssl-certs-darwin.patch
deleted file mode 100644
index bb2d048542cb..000000000000
--- a/pkgs/development/libraries/openssl/3.5/use-etc-ssl-certs-darwin.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/include/internal/common.h b/include/internal/common.h
-index 15666f1..d91e25b 100644
---- a/include/internal/common.h
-+++ b/include/internal/common.h
-@@ -83,7 +83,7 @@ __owur static ossl_inline int ossl_assert_int(int expr, const char *exprstr,
- #ifndef OPENSSL_SYS_VMS
- #define X509_CERT_AREA OPENSSLDIR
- #define X509_CERT_DIR OPENSSLDIR "/certs"
--#define X509_CERT_FILE OPENSSLDIR "/cert.pem"
-+#define X509_CERT_FILE "/nix/var/nix/profiles/default/etc/ssl/certs/ca-bundle.crt"
- #define X509_PRIVATE_DIR OPENSSLDIR "/private"
- #define CTLOG_FILE OPENSSLDIR "/ct_log_list.cnf"
- #else
diff --git a/pkgs/development/libraries/openssl/3.5/use-etc-ssl-certs.patch b/pkgs/development/libraries/openssl/3.5/use-etc-ssl-certs.patch
index e0fb994161de..748fb0105ad4 100644
--- a/pkgs/development/libraries/openssl/3.5/use-etc-ssl-certs.patch
+++ b/pkgs/development/libraries/openssl/3.5/use-etc-ssl-certs.patch
@@ -11,3 +11,26 @@ index 15666f1..d91e25b 100644
  #define X509_PRIVATE_DIR OPENSSLDIR "/private"
  #define CTLOG_FILE OPENSSLDIR "/ct_log_list.cnf"
  #else
+diff --git a/crypto/x509/x509_def.c b/crypto/x509/x509_def.c
+--- a/crypto/x509/x509_def.c
++++ b/crypto/x509/x509_def.c
+@@ -9,4 +9,6 @@
+ #include <stdio.h>
++#include <errno.h>
++#include <sys/stat.h>
+ #include "internal/e_os.h"
+ #include "internal/cryptlib.h"
+ #include "internal/thread_once.h"
+@@ -95,6 +97,12 @@ const char *X509_get_default_cert_file(void)
+     RUN_ONCE(&openssldir_setup_init, do_openssldir_setup);
+     return x509_cert_fileptr;
+ #else
++    struct stat st;
++
++    /* Preserve the system trust policy whenever its bundle exists. */
++    if (stat(X509_CERT_FILE, &st) < 0 && errno == ENOENT)
++        return "/nix/var/nix/profiles/default/etc/ssl/certs/ca-bundle.crt";
++
+     return X509_CERT_FILE;
+ #endif
+ }
diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 6fa3912ed099..ac5ae609d848 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -377,7 +377,17 @@ let
           rm -rf $dev/lib/cmake
         '';
 
-      passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+      passthru.tests = {
+        pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+      }
+      // lib.optionalAttrs stdenv.hostPlatform.isLinux {
+        certificate-discovery = testers.runNixOSTest (
+          import ./tests/certificate-discovery.nix {
+            inherit lib;
+            openssl = finalAttrs.finalPackage;
+          }
+        );
+      };
 
       strictDeps = true;
       __structuredAttrs = true;
@@ -424,13 +434,8 @@ in
       # This patch disables build-time detection.
       ./3.5/openssl-disable-kernel-detection.patch
 
-      # Look up SSL certificates in /etc rather than the immutable installation directory
-      (
-        if stdenv.hostPlatform.isDarwin then
-          ./3.5/use-etc-ssl-certs-darwin.patch
-        else
-          ./3.5/use-etc-ssl-certs.patch
-      )
+      # Prefer the system CA bundle, then fall back to the default Nix profile.
+      ./3.5/use-etc-ssl-certs.patch
     ];
 
     withDocs = true;
@@ -449,13 +454,8 @@ in
       # This patch disables build-time detection.
       ./3.5/openssl-disable-kernel-detection.patch
 
-      # Look up SSL certificates in /etc rather than the immutable installation directory
-      (
-        if stdenv.hostPlatform.isDarwin then
-          ./3.5/use-etc-ssl-certs-darwin.patch
-        else
-          ./3.5/use-etc-ssl-certs.patch
-      )
+      # Prefer the system CA bundle, then fall back to the default Nix profile.
+      ./3.5/use-etc-ssl-certs.patch
     ];
 
     withDocs = true;
diff --git a/pkgs/development/libraries/openssl/tests/certificate-discovery.nix b/pkgs/development/libraries/openssl/tests/certificate-discovery.nix
new file mode 100644
index 000000000000..32d75d4e1a7a
--- /dev/null
+++ b/pkgs/development/libraries/openssl/tests/certificate-discovery.nix
@@ -0,0 +1,144 @@
+{ lib, openssl }:
+
+{
+  name = "openssl-${openssl.version}-certificate-discovery";
+
+  nodes.machine = {
+    security.pki.installCACerts = false;
+    users.users.verifier.isNormalUser = true;
+  };
+
+  testScript = ''
+    import shlex
+    from enum import Enum
+
+    class State(Enum):
+        UNSET = "unset"
+        MISSING = "missing"
+        VALID = "valid"
+        INVALID = "invalid"
+        UNREADABLE = "unreadable"
+        DANGLING = "dangling"
+        EMPTY = "empty"
+
+    start_all()
+
+    system_bundle = "/etc/ssl/certs/ca-certificates.crt"
+    profile_bundle = "/nix/var/nix/profiles/default/etc/ssl/certs/ca-bundle.crt"
+    authorities = ["system", "profile", "ssl", "nix"]
+
+    machine.succeed("mkdir -p /tmp/certificates /etc/ssl/certs /nix/var/nix/profiles/default/etc/ssl/certs")
+    for authority in authorities:
+        machine.succeed(
+            "${lib.getExe openssl} req -x509 -newkey rsa:2048 -noenc -days 1 "
+            f"-subj /CN={authority} -keyout /tmp/certificates/{authority}.key "
+            f"-out /tmp/certificates/{authority}.pem"
+        )
+
+    machine.succeed("printf 'invalid certificate bundle' > /tmp/certificates/invalid.pem")
+    machine.succeed("install -m 000 /tmp/certificates/nix.pem /tmp/certificates/unreadable.pem")
+
+    def set_bundle(path: str, state: State, authority: str):
+        machine.succeed(f"rm -f {path}")
+        match state:
+            case State.MISSING:
+                return
+            case State.DANGLING:
+                machine.succeed(f"ln -s /tmp/certificates/missing.pem {path}")
+                return
+            case State.VALID:
+                source, mode = authority, "644"
+            case State.INVALID:
+                source, mode = "invalid", "644"
+            case State.UNREADABLE:
+                source, mode = authority, "000"
+            case _:
+                raise ValueError(f"Unsupported bundle state: {state}")
+
+        machine.succeed(f"install -m {mode} /tmp/certificates/{source}.pem {path}")
+
+    def check_trust(expected, overrides=None, explicit_bundle=None):
+        environment = "env -u NIX_SSL_CERT_FILE -u SSL_CERT_FILE"
+        for name, path in (overrides or {}).items():
+            environment += " " + shlex.quote(f"{name}={path}")
+
+        # Run without root privileges so unreadable bundles really are unreadable.
+        command = (
+            "runuser -u verifier -- " + environment +
+            " ${lib.getExe openssl} verify -no-CApath -no-CAstore"
+        )
+        if explicit_bundle is not None:
+            command += " -CAfile " + shlex.quote(explicit_bundle)
+
+        for authority in authorities:
+            verify = command + f" /tmp/certificates/{authority}.pem"
+            if authority == expected:
+                machine.succeed(verify)
+            else:
+                machine.fail(verify)
+
+    states = [State.MISSING, State.VALID, State.INVALID, State.UNREADABLE, State.DANGLING]
+    for system_state in states:
+        for profile_state in states:
+            with subtest(f"system={system_state.value}, profile={profile_state.value}"):
+                set_bundle(system_bundle, system_state, "system")
+                set_bundle(profile_bundle, profile_state, "profile")
+                match system_state, profile_state:
+                    case State.VALID, _:
+                        expected = "system"
+                    case State.MISSING | State.DANGLING, State.VALID:
+                        expected = "profile"
+                    case _:
+                        expected = None
+                check_trust(expected)
+
+    set_bundle(system_bundle, State.VALID, "system")
+    set_bundle(profile_bundle, State.VALID, "profile")
+
+    def override_path(state: State, authority: str):
+        match state:
+            case State.VALID:
+                return f"/tmp/certificates/{authority}.pem"
+            case State.EMPTY:
+                return ""
+            case State.INVALID | State.MISSING | State.UNREADABLE:
+                return f"/tmp/certificates/{state.value}.pem"
+            case _:
+                raise ValueError(f"Unsupported override state: {state}")
+
+    # Explicit environment overrides must not fall back, even when unusable.
+    override_states = [State.UNSET, State.VALID, State.INVALID, State.MISSING, State.UNREADABLE, State.EMPTY]
+    for nix_state in override_states:
+        for ssl_state in override_states:
+            with subtest(f"NIX_SSL_CERT_FILE={nix_state.value}, SSL_CERT_FILE={ssl_state.value}"):
+                overrides = {}
+                if ssl_state is not State.UNSET:
+                    overrides["SSL_CERT_FILE"] = override_path(ssl_state, "ssl")
+                if nix_state is not State.UNSET:
+                    overrides["NIX_SSL_CERT_FILE"] = override_path(nix_state, "nix")
+
+                match nix_state, ssl_state:
+                    case State.VALID, _:
+                        expected = "nix"
+                    case State.UNSET, State.VALID:
+                        expected = "ssl"
+                    case State.UNSET, State.UNSET:
+                        expected = "system"
+                    case _:
+                        expected = None
+                check_trust(expected, overrides)
+
+    for state in [State.VALID, State.INVALID, State.MISSING, State.UNREADABLE, State.EMPTY]:
+        with subtest(f"explicit CAfile={state.value} takes precedence over environment overrides"):
+            match state:
+                case State.VALID:
+                    expected = "profile"
+                case _:
+                    expected = None
+            check_trust(
+                expected,
+                {"NIX_SSL_CERT_FILE": "/tmp/certificates/nix.pem", "SSL_CERT_FILE": "/tmp/certificates/ssl.pem"},
+                override_path(state, "profile"),
+            )
+  '';
+}
