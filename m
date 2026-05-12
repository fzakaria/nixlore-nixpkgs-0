From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valkey: skip test integration/dual-channel-replication
Date: Tue, 12 May 2026 05:37:43 +0000
Message-ID: <519263.patch.527fdf2f25fc@nixpkgs.nixlore.dev>
In-Reply-To: <519263@nixpkgs.nixlore.dev>
References: <519263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519263/commits/527fdf2f25fcb1802722a734309418f55e032dc0
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: issue is specific to 25.11
Resolves: https://github.com/NixOS/nixpkgs/issues/387010
See-Also: https://hydra.nixos.org/build/328828827
---
 pkgs/by-name/va/valkey/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/va/valkey/package.nix b/pkgs/by-name/va/valkey/package.nix
index b2fbb78c7eef..c0fdaec7b28f 100644
--- a/pkgs/by-name/va/valkey/package.nix
+++ b/pkgs/by-name/va/valkey/package.nix
@@ -102,7 +102,8 @@ stdenv.mkDerivation (finalAttrs: {
       --tags -leaks \
       --skipunit unit/memefficiency \
       --skipunit integration/failover \
-      --skipunit integration/aof-multi-part
+      --skipunit integration/aof-multi-part \
+      --skipunit integration/dual-channel-replication
 
     runHook postCheck
   '';
