From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.iosched: remove missing maintainer
Date: Tue, 13 Oct 2026 13:38:27 +0000
Message-ID: <573603.patch.08ca9e35410e@nixpkgs.nixlore.dev>
In-Reply-To: <573603@nixpkgs.nixlore.dev>
References: <573603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573603/commits/08ca9e35410e1e9af51a2c2983991ef9863a558f
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mvs was removed from `lib.maintainers` in aeb1a4906f70 (maintainers:
remove mvs, 2026-09-23) / #566270.  Remove the reference in
nixosTests.iosched.meta.maintainers that otherwise causes an evaluation
failure due to the missing attribute.
---
 nixos/tests/iosched.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/iosched.nix b/nixos/tests/iosched.nix
index c113f23f1d6d..63aab365eb8d 100644
--- a/nixos/tests/iosched.nix
+++ b/nixos/tests/iosched.nix
@@ -10,7 +10,7 @@ let
 in
 {
   name = "iosched";
-  meta.maintainers = with pkgs.lib.maintainers; [ mvs ];
+  meta.maintainers = [ ];
 
   nodes.machine = {
     virtualisation.qemu.options = [
