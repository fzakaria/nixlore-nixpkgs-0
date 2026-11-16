From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.tzpfms: use package from config, *not* unmodified from pkgs
Date: Mon, 16 Nov 2026 07:00:49 +0000
Message-ID: <588918.patch.2cf9d1ae491f@nixpkgs.nixlore.dev>
In-Reply-To: <588918@nixpkgs.nixlore.dev>
References: <588918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588918/commits/2cf9d1ae491f0c08dd4c8a9c98773b486b2f4a26
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If downstream wants to use this test, they may modify `package` but our
test isn’t using that modified package! We want all of this to stay in
sync. `boot.zfs.tzpfms.enable` *does* add the package
`systemPackages`, but for our test that enable flag is under the
specialization (where we will always need our `package`’s binary for the
test regardless).
---
 nixos/tests/tzpfms.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/tzpfms.nix b/nixos/tests/tzpfms.nix
index 4148a87ece1b..8b640e484b5c 100644
--- a/nixos/tests/tzpfms.nix
+++ b/nixos/tests/tzpfms.nix
@@ -8,12 +8,12 @@
   };
 
   nodes.machine =
-    { pkgs, ... }:
+    { config, pkgs, ... }:
     {
       environment.systemPackages = [
         pkgs.jq
         pkgs.parted
-        pkgs.tzpfms
+        config.boot.zfs.tzpfms.package
       ];
 
       boot = {
