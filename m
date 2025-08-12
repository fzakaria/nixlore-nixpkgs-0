From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/20] tests.buildenv: assert that structuredAttrs is broken
Date: Tue, 12 Aug 2025 00:20:52 +0000
Message-ID: <432957.patch.61eaaf618422@nixpkgs.nixlore.dev>
In-Reply-To: <432957@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957/commits/61eaaf618422f26f7d3772285eccb595ba2ea48d
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildEnv's builder.pl reads all inputs from environment variables,
which is incompatible with structuredAttrs (values go into a JSON file
instead). Document this known failure as a test.
---
 pkgs/test/buildenv.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/test/buildenv.nix b/pkgs/test/buildenv.nix
index 952177546579..433be3c7b103 100644
--- a/pkgs/test/buildenv.nix
+++ b/pkgs/test/buildenv.nix
@@ -277,6 +277,19 @@ let
           touch $out
         '';
 
+    # buildEnv's builder.pl reads all inputs from environment variables,
+    # which is incompatible with structuredAttrs (values go into a JSON file instead).
+    # This test documents the known failure so it can be tracked.
+    structuredAttrs-is-broken = pkgs.testers.testBuildFailure' {
+      drv = buildEnv {
+        name = "test-env-structuredAttrs";
+        paths = [ pkgs.hello ];
+        derivationArgs.__structuredAttrs = true;
+      };
+      expectedBuilderExitCode = 255; # Perl's `die` exits with code 255
+      expectedBuilderLogEntries = [ "malformed JSON string" ];
+    };
+
     ignoreCollisions =
       pkgs.runCommand "test-buildenv-ignoreCollisions"
         {
