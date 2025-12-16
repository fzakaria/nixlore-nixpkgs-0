From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ir-lv2: use src from web.archive
Date: Tue, 16 Dec 2025 06:23:48 +0000
Message-ID: <471260.patch.0b25cce54944@nixpkgs.nixlore.dev>
In-Reply-To: <471260@nixpkgs.nixlore.dev>
References: <471260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471260/commits/0b25cce54944b6c593d2b7eb025ef8b7ccfcd3af
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes: https://github.com/NixOS/nixpkgs/issues/463147
---
 pkgs/by-name/ir/ir-lv2/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ir/ir-lv2/package.nix b/pkgs/by-name/ir/ir-lv2/package.nix
index 6c71d88a64bc..02d5adce0b7f 100644
--- a/pkgs/by-name/ir/ir-lv2/package.nix
+++ b/pkgs/by-name/ir/ir-lv2/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchgit,
+  fetchurl,
   fftw,
   gtk2,
   lv2,
@@ -15,10 +15,10 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "ir.lv2";
   version = "1.4.0";
 
-  src = fetchgit {
-    url = "https://git.hq.sig7.se/ir.lv2.git";
-    rev = "1d4a4f9b1aad6223d541ebb0c16d85d527478222";
-    hash = "sha256-6/KpwM/aHMNvtpf3/BJQjGe1kRZx3NFmV8F6r/bPkII=";
+  # https://github.com/NixOS/nixpkgs/issues/463147#issuecomment-3658352031
+  src = fetchurl {
+    url = "https://web.archive.org/web/20251216014553/https://git.hq.sig7.se/ir.lv2.git/snapshot/1d4a4f9b1aad6223d541ebb0c16d85d527478222.tar.gz";
+    hash = "sha256-lTzj4tf7jNOKnvcZzEbzPqg4aPgXcbCVwIHoV+5G+hU=";
   };
 
   buildInputs = [
