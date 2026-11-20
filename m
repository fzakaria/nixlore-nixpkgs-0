From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs: remove obsolete import unit rewrite
Date: Fri, 20 Nov 2026 22:23:17 +0000
Message-ID: <591038.patch.2de7c08d1e22@nixpkgs.nixlore.dev>
In-Reply-To: <591038@nixpkgs.nixlore.dev>
References: <591038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591038/commits/2de7c08d1e226b8c75c9c1d41c862c066036c129
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/os-specific/linux/zfs/generic.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
index e2b064493a44..cdf1fc02bd0b 100644
--- a/pkgs/os-specific/linux/zfs/generic.nix
+++ b/pkgs/os-specific/linux/zfs/generic.nix
@@ -285,14 +285,6 @@ let
           # Remove provided services as they are buggy
           rm $out/etc/systemd/system/zfs-import-*.service
 
-          for i in $out/etc/systemd/system/*; do
-             if [ -L $i ]; then
-               continue
-             fi
-             sed -i '/zfs-import-scan.service/d' $i
-             substituteInPlace $i --replace-warn "zfs-import-cache.service" "zfs-import.target"
-          done
-
           # Remove tests because they add a runtime dependency on gcc
           rm -rf $out/share/zfs/zfs-tests
         '';
