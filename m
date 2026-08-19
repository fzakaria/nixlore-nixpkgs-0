From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oxide-rs: include cert bundle for tests
Date: Wed, 19 Aug 2026 21:14:38 +0000
Message-ID: <554475.patch.cc0d4d68d66e@nixpkgs.nixlore.dev>
In-Reply-To: <554475@nixpkgs.nixlore.dev>
References: <554475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554475/commits/cc0d4d68d66ee12bfa4c9a2960a7c0e05e23158d
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise tests would panic with failures like:

thread 'test_cmd_auth_status_env' (11387) panicked at cli/tests/test_auth.rs:570:10:
Unexpected failure.
code=101
stderr=```

thread \'main\' (11413) panicked at sdk/src/auth.rs:217:18:
failure to construct underlying client object: reqwest::Error { kind: Builder, source: General(\"No CA certificates were loaded from the system\") }
note: run with RUST_BACKTRACE=1 environment variable to display a backtrace
---
 pkgs/by-name/ox/oxide-rs/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ox/oxide-rs/package.nix b/pkgs/by-name/ox/oxide-rs/package.nix
index 1f96f130c181..f8038a62121d 100644
--- a/pkgs/by-name/ox/oxide-rs/package.nix
+++ b/pkgs/by-name/ox/oxide-rs/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  cacert,
   curl,
   pkg-config,
   libgit2,
@@ -26,6 +27,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./rm-commit-hash-in-version-output.patch
   ];
 
+  nativeCheckInputs = [ cacert ];
+
+  # rust library: reqwest panicks without a bundle present
+  preCheck = ''
+    export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
+  '';
+
   checkFlags = [
     # skip since output check includes git commit hash
     "--skip=cmd_version::version_success"
