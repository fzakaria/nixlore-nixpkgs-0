From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qemu: cache minimal variant
Date: Fri, 11 Sep 2026 22:39:28 +0000
Message-ID: <562414.patch.a693442adafc@nixpkgs.nixlore.dev>
In-Reply-To: <562414@nixpkgs.nixlore.dev>
References: <562414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562414/commits/a693442adafc4accf36800374ed2e5ac3698ae63
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qemu_test cannot be used as it breaks ownership in 9p shares. The next
closest thing is the minimal variant, so lets cache it, too.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4b81c8526205..119cc3d72592 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7855,7 +7855,7 @@ with pkgs;
       cephSupport = lib.meta.availableOn stdenv.hostPlatform ceph;
     }
   );
-
+  qemu_minimal = lowPrio (qemu.override { minimal = true; });
   qemu_test = lowPrio (
     qemu.override {
       nixosTestRunner = true;
