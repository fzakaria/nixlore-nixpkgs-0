From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/23] swh: use `lib.getExe'`
Date: Mon, 16 Mar 2026 07:08:40 +0000
Message-ID: <500321.patch.4cd88f726b4f@nixpkgs.nixlore.dev>
In-Reply-To: <500321@nixpkgs.nixlore.dev>
References: <500321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500321/commits/4cd88f726b4f06d7cde14028339304500ff15b25
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swh/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/swh/package.nix b/pkgs/by-name/sw/swh/package.nix
index 95828a6665d4..b8492d8c4803 100644
--- a/pkgs/by-name/sw/swh/package.nix
+++ b/pkgs/by-name/sw/swh/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   python3Packages,
   writeShellApplication,
   withSwhPythonPackages ? [
@@ -19,7 +20,7 @@ in
 writeShellApplication {
   name = "swh";
   text = ''
-    ${python3'}/bin/swh "$@"
+    ${lib.getExe' python3' "swh"} "$@"
   '';
   meta = {
     inherit (python3Packages.swh-core.meta) license mainProgram platforms;
