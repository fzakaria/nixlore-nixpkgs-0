From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/lib/testing: don't require kvm if only containers are specified
Date: Fri, 03 Jul 2026 23:20:25 +0000
Message-ID: <538271.patch.bb3215658765@nixpkgs.nixlore.dev>
In-Reply-To: <538271@nixpkgs.nixlore.dev>
References: <538271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538271/commits/bb3215658765d60e8086585dfbcd10038599bfdb
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows containers to be run on systems that don't have the `kvm` feature enabled,
like VMs that don't support nested virt.
---
 nixos/lib/testing/run.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
index b8a850489ffe..f97489f67be5 100644
--- a/nixos/lib/testing/run.nix
+++ b/nixos/lib/testing/run.nix
@@ -57,8 +57,8 @@ let
       };
       kvm = mkOption {
         type = types.bool;
-        default = isLinux;
-        defaultText = lib.literalMD "`true` if built to run on Linux.";
+        default = isLinux && nodes != { };
+        defaultText = lib.literalMD "`true` if built to run on Linux and any virtual machines are specified.";
         description = "Whether Linux KVM virtualization is required when running this test. Can be disabled to allow emulated execution.";
       };
       apple-virt = mkOption {
