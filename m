From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/webhook: listen on localhost by default (breaking)
Date: Thu, 12 Nov 2026 19:57:08 +0000
Message-ID: <587339.patch.fd04775ad396@nixpkgs.nixlore.dev>
In-Reply-To: <587339@nixpkgs.nixlore.dev>
References: <587339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587339/commits/fd04775ad39643a0119d7852002b646da7dad8c2
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/webhook.nix | 4 +---
 nixos/tests/webhook.nix                       | 1 +
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
index 82aedf1fbffa..1dd9b45987ed 100644
--- a/nixos/modules/services/networking/webhook.nix
+++ b/nixos/modules/services/networking/webhook.nix
@@ -73,12 +73,10 @@ in
       };
       ip = mkOption {
         type = types.str;
-        default = "0.0.0.0";
+        default = "127.0.0.1";
         description = ''
           The IP webhook should serve hooks on.
 
-          The default means it can be reached on any interface if `openFirewall = true`.
-
           Overwritten by the `listenStream` option.
         '';
       };
diff --git a/nixos/tests/webhook.nix b/nixos/tests/webhook.nix
index 1c8b69f7cce9..3baac63d9b0a 100644
--- a/nixos/tests/webhook.nix
+++ b/nixos/tests/webhook.nix
@@ -18,6 +18,7 @@ in
 
     services.webhook = {
       enable = true;
+      ip = "0.0.0.0";
       port = internalPort;
       openFirewall = true;
       hooks = {
