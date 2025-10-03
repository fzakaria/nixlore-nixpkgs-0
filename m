From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] nixos/bcachefs: fix warning
Date: Fri, 03 Oct 2025 10:34:31 +0000
Message-ID: <448195.patch.7a1e72cf7617@nixpkgs.nixlore.dev>
In-Reply-To: <448195@nixpkgs.nixlore.dev>
References: <448195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448195/commits/7a1e72cf76170a50cc2739473f8a42a1c22abdd7
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 62a07189b4433eb2657160d3c960297c5042b859)
---
 nixos/modules/tasks/filesystems/bcachefs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
index f223bd80dbe8..bbd9b40ad8e5 100644
--- a/nixos/modules/tasks/filesystems/bcachefs.nix
+++ b/nixos/modules/tasks/filesystems/bcachefs.nix
@@ -242,7 +242,7 @@ in
           }
         ];
 
-        warnings = lib.mkIf config.boot.kernelPackages.bcachefs.meta.broken [
+        warnings = lib.mkIf cfg.modulePackage.meta.broken [
           ''
             Using unmaintained in-tree bcachefs kernel module. This
             will be removed in 26.05. Please use a kernel supported
