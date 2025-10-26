From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] grub: lib.any -> lib.hasAttr
Date: Sun, 26 Oct 2025 11:13:12 +0000
Message-ID: <455794.patch.e49d973ccf97@nixpkgs.nixlore.dev>
In-Reply-To: <455794@nixpkgs.nixlore.dev>
References: <455794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455794/commits/e49d973ccf97c990dbb75ea33094a2225f867758
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/grub/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/grub/default.nix b/pkgs/tools/misc/grub/default.nix
index 66f7c981fff4..67bb18b52806 100644
--- a/pkgs/tools/misc/grub/default.nix
+++ b/pkgs/tools/misc/grub/default.nix
@@ -71,7 +71,7 @@ let
     x86_64-linux.target = "i386"; # Xen PVH is only i386 on x86.
   };
 
-  inPCSystems = lib.any (system: stdenv.hostPlatform.system == system) (lib.attrNames pcSystems);
+  inPCSystems = lib.hasAttr stdenv.hostPlatform.system pcSystems;
 
   gnulib = fetchgit {
     url = "https://https.git.savannah.gnu.org/git/gnulib.git";
