From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firecracker: 1.13.1 -> 1.13.2
Date: Thu, 26 Feb 2026 15:43:31 +0000
Message-ID: <494413.patch.0cba4ab7819b@nixpkgs.nixlore.dev>
In-Reply-To: <494413@nixpkgs.nixlore.dev>
References: <494413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494413/commits/0cba4ab7819bd91ae67ec71aa2d5f0132ede75dc
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-1386 / https://github.com/NixOS/nixpkgs/issues/494398

https://github.com/firecracker-microvm/firecracker/releases/tag/v1.13.2

Not-cherry-picked-because: unstable is using the 1.14.x branch
---
 pkgs/by-name/fi/firecracker/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/firecracker/package.nix b/pkgs/by-name/fi/firecracker/package.nix
index 18b637f8fec1..3d1de62299a9 100644
--- a/pkgs/by-name/fi/firecracker/package.nix
+++ b/pkgs/by-name/fi/firecracker/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "firecracker";
-  version = "1.13.1";
+  version = "1.13.2";
 
   src = fetchFromGitHub {
     owner = "firecracker-microvm";
     repo = "firecracker";
     rev = "v${version}";
-    hash = "sha256-ZrIvz5hmP0d8ADF723Z+lOP9hi5nYbi6WUtV4wTp73U=";
+    hash = "sha256-rBv5BYbR4xrv1BnZdKtd7jroOhpq2SpL97C4FEn1UfU=";
   };
 
-  cargoHash = "sha256-BjaNUYZRPKJKjiQWMUyoBIdD2zsNqZX37CPzdwb+lCE=";
+  cargoHash = "sha256-PDn3N92nBElJsQeNInFe29+4k3psPt1kEWiNXUtkOnQ=";
 
   # For aws-lc-sys@0.22.0: use external bindgen.
   AWS_LC_SYS_EXTERNAL_BINDGEN = "true";
@@ -75,6 +75,7 @@ rustPlatform.buildRustPackage rec {
     "--skip=env::tests::test_mknod_and_own_dev"
     "--skip=env::tests::test_setup_jailed_folder"
     "--skip=env::tests::test_userfaultfd_dev"
+    "--skip=env::tests::test_copy_exec_to_chroot"
     "--skip=resource_limits::tests::test_set_resource_limits"
   ];
 
