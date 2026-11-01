From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <niklas@benaco.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] DO NOT MERGE WITHOUT UPDATE: cacert: add `blocklistIgnoreNonMatching`, `blocklistFailOnNonMatching`
Date: Sun, 01 Nov 2026 22:49:21 +0000
Message-ID: <581985.patch.d1561e56d6e4@nixpkgs.nixlore.dev>
In-Reply-To: <581985@nixpkgs.nixlore.dev>
References: <581985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581985/commits/d1561e56d6e46036cb3d74e8cfb11b940504773a
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DO NOT MERGE WITHOUT UPDATE
  because this commit should be combined with
  the one that updates do the version that has `buildcatrust` PR
  https://github.com/nix-community/buildcatrust/pull/19 in it,
  because the CLI flags change and `--blocklist` is an ambiguous
  Python `argparse` prefix with that version;
  then remove this note.

Names in `blocklistIgnoreNonMatching` that match no certificate in the
NSS store only produce a build-time warning instead of failing the build.

`blocklistFailOnNonMatching` has the strict behaviour of `blacklist`,
which is kept as a legacy name for it.

Uses buildcatrust's new `--blocklist_ignoring_nonmatching_input`.
Also pass `--blocklist_input` by its full name, because the abbreviation
`--blocklist` is ambiguous since that buildcatrust version.

See https://github.com/NixOS/nixpkgs/issues/249080

Assisted-By: Claude Opus 5.5, human review
---
 pkgs/by-name/ca/cacert/package.nix | 52 ++++++++++++++++++++++++++++--
 1 file changed, 50 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cacert/package.nix b/pkgs/by-name/ca/cacert/package.nix
index 0c5f16b2ab7a..2313ca856b3c 100644
--- a/pkgs/by-name/ca/cacert/package.nix
+++ b/pkgs/by-name/ca/cacert/package.nix
@@ -4,6 +4,13 @@
   writeText,
   fetchurl,
   buildcatrust,
+  # CA names (or `buildcatrust` keys) to distrust.
+  # The build fails if one of them matches no certificate in the store.
+  blocklistFailOnNonMatching ? [ ],
+  # Like `blocklistFailOnNonMatching`, but names that match no certificate in the store
+  # (e.g. because upstream removed it) only produce a build-time warning.
+  blocklistIgnoreNonMatching ? [ ],
+  # Legacy name; behaves like `blocklistFailOnNonMatching`.
   blacklist ? [ ],
   extraCertificateFiles ? [ ],
   extraCertificateStrings ? [ ],
@@ -15,7 +22,12 @@
 }:
 
 let
-  blocklist = writeText "cacert-blocklist.txt" (lib.concatStringsSep "\n" blacklist);
+  blocklistFailOnNonMatchingFile = writeText "cacert-blocklist.txt" (
+    lib.concatStringsSep "\n" (blacklist ++ blocklistFailOnNonMatching)
+  );
+  blocklistIgnoreNonMatchingFile = writeText "cacert-blocklist-ignore-nonmatching.txt" (
+    lib.concatStringsSep "\n" blocklistIgnoreNonMatching
+  );
   extraCertificatesBundle = writeText "cacert-extra-certificates-bundle.crt" (
     lib.concatStringsSep "\n\n" extraCertificateStrings
   );
@@ -79,7 +91,8 @@ stdenv.mkDerivation {
       --ca_bundle_input "${extraCertificatesBundle}" ${
         lib.escapeShellArgs (map (arg: "${arg}") extraCertificateFiles)
       } \
-      --blocklist "${blocklist}" \
+      --blocklist_input "${blocklistFailOnNonMatchingFile}" \
+      --blocklist_ignoring_nonmatching_input "${blocklistIgnoreNonMatchingFile}" \
       --ca_bundle_output ca-bundle.crt \
       --ca_standard_bundle_output ca-no-trust-rules-bundle.crt \
       --ca_unpacked_output unbundled \
@@ -180,6 +193,41 @@ stdenv.mkDerivation {
               touch "$out"
             '';
 
+        # Test that `blocklistIgnoreNonMatching` distrusts the existing CAs and ignores nonexistent ones.
+        blocklist-ignore-nonmatching =
+          let
+            caName = "CFCA EV ROOT";
+            caFingerprint = "5C:C3:D7:8E:4E:1D:5E:45:54:7A:04:E6:87:3E:64:F9:0C:F9:53:6D:1C:CC:2E:F8:00:F3:55:C4:C5:FD:70:FD";
+          in
+          runCommand "verify-the-cacert-filter-ignore-nonmatching-output"
+            {
+              cacert = cacert.unbundled;
+              cacertWithExcludes =
+                (cacert.override {
+                  blocklistIgnoreNonMatching = [
+                    caName
+                    "This CA does not exist in the NSS store"
+                  ];
+                }).unbundled;
+
+              nativeBuildInputs = [ openssl ];
+            }
+            ''
+              ${isTrusted}
+
+              isTrusted "$cacert" "${caName}" "${caFingerprint}" || ({
+                echo "CA fingerprint ${caFingerprint} (${caName}) is missing from the CA bundle. Consider picking a different CA for the blacklist test." >&2
+                exit 1
+              })
+
+              isTrusted "$cacertWithExcludes" "${caName}" "${caFingerprint}" && ({
+                echo "CA fingerprint ${caFingerprint} (${caName}) is present in the cacertWithExcludes bundle." >&2
+                exit 1
+              })
+
+              touch "$out"
+            '';
+
         # Test that we can add additional certificates to the store, and have them be trusted.
         extra-certificates =
           let
