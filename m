From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/48] incus: rely on Python environment splicing
Date: Mon, 12 Oct 2026 05:03:23 +0000
Message-ID: <573073.patch.5430752277ca@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/5430752277ca0cb14dd5530ebb55feb575dabecf
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/incus/generic.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/incus/generic.nix b/pkgs/by-name/in/incus/generic.nix
index ed4e81edcfd3..69b2935bfa0d 100644
--- a/pkgs/by-name/in/incus/generic.nix
+++ b/pkgs/by-name/in/incus/generic.nix
@@ -22,6 +22,7 @@
   libcap,
   lxc,
   pkg-config,
+  python3,
   sqlite,
   udev,
   udevCheckHook,
@@ -32,7 +33,7 @@
 
 let
   pname = "incus${lib.optionalString lts "-lts"}";
-  docsPython = buildPackages.python3.withPackages (
+  docsPython = python3.withPackages (
     py: with py; [
       furo
       gitpython
