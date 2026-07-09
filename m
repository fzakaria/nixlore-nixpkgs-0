From: "Lukas Wurzinger" <lukas@wrz.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rsync: add ssh to $PATH
Date: Thu, 09 Jul 2026 16:39:09 +0000
Message-ID: <540051.patch.369b307ab6a8@nixpkgs.nixlore.dev>
In-Reply-To: <540051@nixpkgs.nixlore.dev>
References: <540051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540051/commits/369b307ab6a8c6ebc92f63130eb0f2e4dc50c64a
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/rsync.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/rsync.nix b/nixos/modules/services/misc/rsync.nix
index f0768bf2771c..29f75fc392eb 100644
--- a/nixos/modules/services/misc/rsync.nix
+++ b/nixos/modules/services/misc/rsync.nix
@@ -137,6 +137,7 @@ in
 
           services.${systemdName} = {
             inherit description;
+            path = [ config.programs.ssh.package ];
 
             serviceConfig = {
               Type = "oneshot";
