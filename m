From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/27] nixos/tests/kopia: bump VM memorySize to 2048
Date: Fri, 27 Feb 2026 16:46:24 +0000
Message-ID: <494870.patch.34393c93dc06@nixpkgs.nixlore.dev>
In-Reply-To: <494870@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870/commits/34393c93dc06bb43560a0024d6ff0479a313535f
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test was OOM-ing, so bump the memory by x2
---
 nixos/tests/kopia.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/kopia.nix b/nixos/tests/kopia.nix
index 66def1308ff6..361a76e77d0b 100644
--- a/nixos/tests/kopia.nix
+++ b/nixos/tests/kopia.nix
@@ -92,6 +92,8 @@ in
       ...
     }:
     {
+      virtualisation.memorySize = 2048;
+
       systemd.tmpfiles.rules = lib.mapAttrsToList (
         _: backup: "d ${backup.repository.filesystem.path} 0700 root root -"
       ) (lib.filterAttrs (_: backup: backup.repository ? filesystem) config.services.kopia.backups);
