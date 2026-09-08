From: "NCBlizzard" <173630231+NCBlizzard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] apollo: skip the module test on aarch64
Date: Tue, 08 Sep 2026 13:22:50 +0000
Message-ID: <561261.patch.a79c16057d3c@nixpkgs.nixlore.dev>
In-Reply-To: <561261@nixpkgs.nixlore.dev>
References: <561261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561261/commits/a79c16057d3ca0f55b85b503f81bdd879d225bd1
X-GitHub-Login: AIBlizzard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test boots a full X11 desktop VM. On CI aarch64 workers (no KVM,
TCG emulation) the guest is still in early boot when the test driver's
backdoor timeout expires, so the run fails for infra reasons unrelated
to the package. Mark the test broken on aarch64, as the reference
sunshine test does.

Assisted-by: Hermes Agent (Nous Research), Qwen 3.8
---
 nixos/tests/apollo.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/apollo.nix b/nixos/tests/apollo.nix
index d149a35e21b3..26cc8699a8bc 100644
--- a/nixos/tests/apollo.nix
+++ b/nixos/tests/apollo.nix
@@ -3,6 +3,10 @@
   name = "apollo";
 
   meta = {
+    # The aarch64 VM in CI boots under TCG (no KVM); the full X11 stack
+    # outlasts the test driver's boot timeout. Same treatment as the
+    # sunshine test.
+    broken = pkgs.stdenv.hostPlatform.isAarch64;
     maintainers = [ lib.maintainers.NCBlizzard ];
     timeout = 600;
   };
