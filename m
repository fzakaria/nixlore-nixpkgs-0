From: "Else, Someone" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.lix-required-mounts: init
Date: Wed, 02 Sep 2026 12:05:25 +0000
Message-ID: <559116.patch.d29c6a9f028c@nixpkgs.nixlore.dev>
In-Reply-To: <559116@nixpkgs.nixlore.dev>
References: <559116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559116/commits/d29c6a9f028c94421950b2edc0424a53b0d98dfe
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lix:s implementation of pre-build-hooks features a TODO for checking
whether extra-sandbox-paths actually work, and afaict they are presently broken.
Adding a test on our side first?
---
 nixos/tests/all-tests.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 4839cb6ec95c..45f8aa626c0a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -994,6 +994,12 @@ in
   livebook-service = runTest ./livebook-service.nix;
   livekit = runTest ./networking/livekit.nix;
   lix = runTest ./lix.nix;
+  lix-required-mounts = runTest {
+    imports = [ ./nix-required-mounts ];
+    nodes.machine = { pkgs, ... }: {
+      nix.package = pkgs.lix;
+    };
+  };
   lk-jwt-service = runTest ./matrix/lk-jwt-service.nix;
   llama-swap = import ./web-servers/llama-swap.nix {
     inherit pkgs runTest;
