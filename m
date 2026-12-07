From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cc-switch-cli: skip some darwin tests
Date: Mon, 07 Dec 2026 18:46:15 +0000
Message-ID: <598884.patch.9b8f11659b2e@nixpkgs.nixlore.dev>
In-Reply-To: <598884@nixpkgs.nixlore.dev>
References: <598884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598884/commits/9b8f11659b2ee45f353f8bc9036f9c128fd914f1
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207184615.Oo9bMP07F0sQoU1bcRLN-vdpP57GpZv0sibBSXvWSKw@z>

Two sets of unit tests fail on darwin builds:

- init_rejects_unsafe_config_dir: /tmp is a symlink to
  /private/tmp on macOS, so Database::init() fails on the
  symlink check before reaching the CC_SWITCH_CONFIG_DIR
  validation the test asserts on.

- the chflags-based tests using the Immutable helper
  (a_publish_that_fails_midway_keeps_its_staged_file_and_
  rolls_forward_later, a_publish_that_fails_on_the_first_
  file_changes_nothing): the darwin nix sandbox does not
  mount /usr/bin, so /usr/bin/chflags cannot be spawned;
  the first failure panics in Drop during cleanup and
  SIGABRTs the whole --lib test process.
---
 pkgs/by-name/cc/cc-switch-cli/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/cc/cc-switch-cli/package.nix b/pkgs/by-name/cc/cc-switch-cli/package.nix
index c4c75137ebbd..210c6abd9240 100644
--- a/pkgs/by-name/cc/cc-switch-cli/package.nix
+++ b/pkgs/by-name/cc/cc-switch-cli/package.nix
@@ -84,6 +84,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     # flaky: concurrency bug depends on the builder cores
     "--skip=parser_results_are_delivered_in_completion_order"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # darwin: /tmp is a symlink to /private/tmp, so init fails on the
+    # symlink check before reaching the CC_SWITCH_CONFIG_DIR validation
+    "--skip=init_rejects_unsafe_config_dir"
+
+    # darwin sandbox: /usr/bin is not mounted, so /usr/bin/chflags,
+    # used by the Immutable test helper, is unavailable
+    "--skip=a_publish_that_fails_midway_keeps_its_staged_file_and_rolls_forward_later"
+    "--skip=a_publish_that_fails_on_the_first_file_changes_nothing"
   ];
 
   meta = {
