From: "Michael Schneider" <michael@m1-s.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: only require kvm/apple-virt system features when forceAccel is set
Date: Tue, 26 May 2026 07:31:02 +0000
Message-ID: <524345.patch.41d52e90c21c@nixpkgs.nixlore.dev>
In-Reply-To: <524345@nixpkgs.nixlore.dev>
References: <524345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524345/commits/41d52e90c21ce6970012746adeec2f2ef566e397
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/run.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
index 0b35007f0c0b..09cd09738970 100644
--- a/nixos/lib/testing/run.nix
+++ b/nixos/lib/testing/run.nix
@@ -58,14 +58,14 @@ let
       };
       kvm = mkOption {
         type = types.bool;
-        default = isLinux;
-        defaultText = lib.literalMD "`true` if built to run on Linux.";
+        default = config.qemu.forceAccel && isLinux;
+        defaultText = lib.literalMD "`true` if `qemu.forceAccel` is enabled and built to run on Linux.";
         description = "Whether Linux KVM virtualization is required when running this test. Can be disabled to allow emulated execution.";
       };
       apple-virt = mkOption {
         type = types.bool;
-        default = isDarwin;
-        defaultText = lib.literalMD "`true` if built to run on Darwin.";
+        default = config.qemu.forceAccel && isDarwin;
+        defaultText = lib.literalMD "`true` if `qemu.forceAccel` is enabled and built to run on Darwin.";
         description = "Whether Apple virtualization functionality is required for running this test.";
       };
     };
