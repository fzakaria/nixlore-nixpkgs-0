From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bootvine: start service before shutdown.target
Date: Fri, 13 Nov 2026 06:24:16 +0000
Message-ID: <587529.patch.2ea5da3db446@nixpkgs.nixlore.dev>
In-Reply-To: <587529@nixpkgs.nixlore.dev>
References: <587529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587529/commits/2ea5da3db44678dd62cd3db5f309c2f0ff81ba79
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/bootvine.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/system/bootvine.nix b/nixos/modules/services/system/bootvine.nix
index 6e511a900b25..3d199d021768 100644
--- a/nixos/modules/services/system/bootvine.nix
+++ b/nixos/modules/services/system/bootvine.nix
@@ -99,6 +99,7 @@ in
       bootvine-shutdown = {
         description = "Live dependency tree of shutdown jobs";
         wantedBy = [ "shutdown.target" ];
+        before = [ "shutdown.target" ];
         after = [
           "bootvine.service"
           "display-manager.service"
