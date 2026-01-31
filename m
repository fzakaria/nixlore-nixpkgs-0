From: "villor" <villor94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/glance: wait for `network-online.target`
Date: Sat, 31 Jan 2026 14:43:41 +0000
Message-ID: <485644.patch.1cc7c5b06df7@nixpkgs.nixlore.dev>
In-Reply-To: <485644@nixpkgs.nixlore.dev>
References: <485644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485644/commits/1cc7c5b06df7fb83a398c069ef552ddc67df527e
X-GitHub-Login: villor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The glance service fails to start if the network is not up. The current
reliance on `network.target` is insufficient and may cause failure to
start during boot. `network-online.target` is a better choice.

See: https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/
---
 nixos/modules/services/web-apps/glance.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/glance.nix b/nixos/modules/services/web-apps/glance.nix
index 016fb9f7d993..305d32c65967 100644
--- a/nixos/modules/services/web-apps/glance.nix
+++ b/nixos/modules/services/web-apps/glance.nix
@@ -162,9 +162,10 @@ in
     systemd.services.glance = {
       description = "Glance feed dashboard server";
       wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
       # adding nss-user-lookup.target is a fix for https://github.com/NixOS/nixpkgs/issues/409348
       after = [
-        "network.target"
+        "network-online.target"
         "nss-user-lookup.target"
       ];
       requires = [
