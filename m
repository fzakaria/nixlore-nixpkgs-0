From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-hypervisor-firmware: make assert lazy
Date: Tue, 22 Jul 2025 06:25:14 +0000
Message-ID: <427359.patch.8951043ba025@nixpkgs.nixlore.dev>
In-Reply-To: <427359@nixpkgs.nixlore.dev>
References: <427359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427359/commits/8951043ba025bf17c927dd34f22e0d9430c8384a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The assert should not block `meta.platforms` checks from taking effect.
Throwing lazily will allow CI to filter out the package on unsupported
platforms *before* hitting the assert and avoids hacky workarounds.

(cherry picked from commit 4fac5087390484b2b39895cc54b98d68c28475d0)
---
 .../virtualization/rust-hypervisor-firmware/default.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix b/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix
index 749e6b46ec19..0a8c571f5394 100644
--- a/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix
+++ b/pkgs/applications/virtualization/rust-hypervisor-firmware/default.nix
@@ -12,14 +12,14 @@ let
 
 in
 
-assert lib.assertMsg (builtins.pathExists target) "Target spec not found";
-
 let
   cross = import ../../../.. {
     system = stdenv.hostPlatform.system;
     crossSystem = lib.systems.examples."${arch}-embedded" // {
       rust.rustcTarget = "${arch}-unknown-none";
-      rust.platform = lib.importJSON target;
+      rust.platform =
+        assert lib.assertMsg (builtins.pathExists target) "Target spec not found";
+        lib.importJSON target;
     };
   };
 
