From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] ir-lv2: use src from web.archive
Date: Mon, 22 Dec 2025 03:01:23 +0000
Message-ID: <473151.patch.3a410f65c82b@nixpkgs.nixlore.dev>
In-Reply-To: <473151@nixpkgs.nixlore.dev>
References: <473151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473151/commits/3a410f65c82b280261e90d7893fb076a4563d2c1
X-GitHub-Login: jakubrpawlowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes: https://github.com/NixOS/nixpkgs/issues/463147
(cherry picked from commit 0b25cce54944b6c593d2b7eb025ef8b7ccfcd3af)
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
