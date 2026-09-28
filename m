From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.linux-builder-vz-store-gc: add maintainers
Date: Mon, 28 Sep 2026 02:08:14 +0000
Message-ID: <567723.patch.a8b4c8ac945f@nixpkgs.nixlore.dev>
In-Reply-To: <567723@nixpkgs.nixlore.dev>
References: <567723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567723/commits/a8b4c8ac945f80abe4961526ebe3bed02349d46e
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/linux-builder-vz-store-gc.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/linux-builder-vz-store-gc.nix b/nixos/tests/linux-builder-vz-store-gc.nix
index 2686ed4f798e..604ea177de4e 100644
--- a/nixos/tests/linux-builder-vz-store-gc.nix
+++ b/nixos/tests/linux-builder-vz-store-gc.nix
@@ -1,10 +1,11 @@
-{ lib, ... }:
+{ hostPkgs, lib, ... }:
 
 {
   # Strictly speaking, this is not a precise test for VZ builder, but we don't
   # have vzvm backend for nixos tests, so we use qemu here, with config that
   # matches linux-builder-vz disk layout.
   name = "linux-builder-vz-store-gc";
+  meta.maintainers = hostPkgs.darwin.linux-builder-vz.meta.maintainers;
 
   nodes.machine = {
     nix.enable = true;
