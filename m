From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/61] nixos/rauc: Disable tests
Date: Mon, 12 Oct 2026 01:05:15 +0000
Message-ID: <573038.patch.5dc1c542d646@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/5dc1c542d64630277c251dc8bed53f75b9b97cd2
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/rauc.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/rauc.nix b/nixos/tests/rauc.nix
index b5db80d2d29a..545b3d0b7a04 100644
--- a/nixos/tests/rauc.nix
+++ b/nixos/tests/rauc.nix
@@ -3,6 +3,8 @@
 {
   name = "rauc";
 
+  meta.broken = builtins.trace "This test depends on the removed scripted stage 1." true;
+
   nodes.machine =
     {
       pkgs,
