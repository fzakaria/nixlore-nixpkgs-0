From: "jthulhu" <jthulhu@2mon.ad>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tola: 0.8.1 -> 0.8.3
Date: Sat, 28 Nov 2026 19:22:18 +0000
Message-ID: <594681.patch.d358869a35f0@nixpkgs.nixlore.dev>
In-Reply-To: <594681@nixpkgs.nixlore.dev>
References: <594681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594681/commits/d358869a35f043f7058284bbeb3d65f829bf1d1c
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the nixpkgs side:
- using the feature flag to disable tests that don't work on Darwin
- disabled tests that require network access
- added dependencies which are now unbundled by default

On the upstream side:
- https://github.com/tola-rs/tola-ssg/releases#release-v0.8.3
- https://github.com/tola-rs/tola-ssg/releases#release-v0.8.2

Of notable interest, Tola now supports proper dependency injection through nix by having an
option that enables process files behind symlinks.
---
 pkgs/by-name/to/tola/package.nix | 35 +++++++++++++++++---------------
 1 file changed, 19 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/to/tola/package.nix b/pkgs/by-name/to/tola/package.nix
index c0c7d9f38c47..e410844fd262 100644
--- a/pkgs/by-name/to/tola/package.nix
+++ b/pkgs/by-name/to/tola/package.nix
@@ -5,45 +5,48 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
-  openssl,
+  aws-lc,
+  cacert,
+  libgit2,
+  sqlite,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
   pname = "tola";
-  version = "0.8.1";
+  version = "0.8.3";
 
   src = fetchFromGitHub {
     owner = "tola-rs";
     repo = "tola-ssg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+3KXgmGsMMtzF75hslACj+Ko/FV0TcquYNeAEolhzRQ=";
+    hash = "sha256-qd0OlY7GK0aONzF7e+nVZBBw7u6W1z+g//VwsaJEMbw=";
   };
 
   nativeBuildInputs = [
     pkg-config
     cmake
-  ];
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin rustPlatform.bindgenHook;
 
   buildInputs = [
-    openssl
+    aws-lc
+    libgit2
+    sqlite
   ];
 
-  cargoHash = "sha256-WxuWDHeX0qobwMz8Ttypls1qQiqUewOfkLwp01CFVXg=";
+  cargoHash = "sha256-MNkfhiQf9Rt9kTkwxjmPCgnjMizuztn4Gf/Y6qQK9tE=";
 
   # Tests bind localhost TCP listeners on macOS.
   __darwinAllowLocalNetworking = true;
 
-  # TODO: drop this list once upstream feature-gates these tests.
-  # FSEvents is unavailable in the Darwin sandbox.
-  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
-    "--skip=dev::rebuild::tests::failed_font_reads_remain_watched"
-    "--skip=dev::rebuild::tests::rejected_config_frees_generator_events"
-    "--skip=dev::watch::fs::tests::failed_candidate_keeps_hook_inputs"
-    "--skip=dev::watch::fs::tests::failed_chain_retry_follows_recorded_hook_output"
-    "--skip=dev::watch::fs::tests::failed_hook_outputs_never_suppress"
-    "--skip=dev::watch::fs::tests::missing_candidate_inputs_wake_recovery"
-    "--skip=dev::watch::fs::tests::repaired_package_input_rechecks_once"
+  # In the Darwin sandbox, FSEvents is not available.  Therefore, we only turn on tests that
+  # require it if we are not on the Darwin platform.
+  checkFeatures = lib.optional (!stdenv.hostPlatform.isDarwin) "fsevents-tests";
+
+  # `reqwest` needs a CA bundle even for localhost tests.
+  nativeCheckInputs = [
+    cacert
   ];
 
   cargoTestFlags = [ "--workspace" ];
