From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/48] optee-os: rely on Python environment splicing
Date: Mon, 12 Oct 2026 05:03:41 +0000
Message-ID: <573073.patch.b9a0bd873b6d@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/b9a0bd873b6d1b56674c17f747b1b86f5e714ea9
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/optee-os/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/optee-os/default.nix b/pkgs/misc/optee-os/default.nix
index 416e87b3dd46..c96609adf1e2 100644
--- a/pkgs/misc/optee-os/default.nix
+++ b/pkgs/misc/optee-os/default.nix
@@ -4,6 +4,7 @@
   lib,
   nukeReferences,
   pkgsBuildBuild,
+  python3,
   stdenv,
 }:
 
@@ -64,7 +65,7 @@ let
         nativeBuildInputs = [
           dtc
           nukeReferences
-          (pkgsBuildBuild.python3.withPackages (
+          (python3.withPackages (
             p: with p; [
               pyelftools
               cryptography
