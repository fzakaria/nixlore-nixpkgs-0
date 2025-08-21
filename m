From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lvm2: fix build on static
Date: Thu, 21 Aug 2025 12:47:44 +0000
Message-ID: <435567.patch.5aecb50780f1@nixpkgs.nixlore.dev>
In-Reply-To: <435567@nixpkgs.nixlore.dev>
References: <435567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435567/commits/5aecb50780f1e201669e525290306e4d22fc8a70
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/lvm2/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/lvm2/common.nix b/pkgs/os-specific/linux/lvm2/common.nix
index 371b4c7aa0a3..dc8af18a8472 100644
--- a/pkgs/os-specific/linux/lvm2/common.nix
+++ b/pkgs/os-specific/linux/lvm2/common.nix
@@ -208,7 +208,7 @@ stdenv.mkDerivation rec {
       moveToOutput lib/libdevmapper.so $lib
     '';
 
-  outputChecks = lib.optionalString (!enableVDO) {
+  outputChecks = lib.optionalAttrs (!stdenv.hostPlatform.isStatic && !enableVDO) {
     out.disallowedRequisites = [
       bash
       bashNonInteractive
