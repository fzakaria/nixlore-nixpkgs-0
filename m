From: "Harish Rajagopal" <harish.rajagopals@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bookorbit: pass environmentFile to migration service
Date: Sun, 11 Oct 2026 20:38:08 +0000
Message-ID: <572953.patch.94dd12ae663b@nixpkgs.nixlore.dev>
In-Reply-To: <572953@nixpkgs.nixlore.dev>
References: <572953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572953/commits/94dd12ae663b9cf98bf41d996645faa67a0ef4cb
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/bookorbit.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/bookorbit.nix b/nixos/modules/services/web-apps/bookorbit.nix
index 04598598dc9c..97a6a9eb73d5 100644
--- a/nixos/modules/services/web-apps/bookorbit.nix
+++ b/nixos/modules/services/web-apps/bookorbit.nix
@@ -210,6 +210,7 @@ in
           User = cfg.user;
           Group = cfg.group;
           Environment = environment;
+          EnvironmentFile = cfg.environmentFile;
 
           ExecStart = getExe' cfg.package "bookorbit-migrate";
         };
