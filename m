From: "Tim Deeb-Swihart" <tim@deebswih.art>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] romm: drop unsupported redis-py kwarg
Date: Wed, 14 Oct 2026 18:21:06 +0000
Message-ID: <574089.patch.2f2c3feba989@nixpkgs.nixlore.dev>
In-Reply-To: <574089@nixpkgs.nixlore.dev>
References: <574089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574089/commits/2f2c3feba98902438e46abbdac3eca8c1c2ae3ce
X-GitHub-Login: tdeebswihart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/romm/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ro/romm/package.nix b/pkgs/by-name/ro/romm/package.nix
index b877fa38cacd..b38867aa5d24 100644
--- a/pkgs/by-name/ro/romm/package.nix
+++ b/pkgs/by-name/ro/romm/package.nix
@@ -36,6 +36,13 @@ stdenvNoCC.mkDerivation (
     postPatch = ''
       substituteInPlace backend/__version__.py \
         --replace-fail '<version>' '${finalAttrs.version}'
+
+      # While RomM disables Redis maintenance notifications it still passes this
+      # option. The redis client (8.0.1) in nixpkgs removed this argument so
+      # fails to launch
+      substituteInPlace backend/handler/redis_handler.py \
+        --replace-fail 'from redis.maint_notifications import MaintNotificationsConfig' "" \
+        --replace-fail '    "maint_notifications_config": MaintNotificationsConfig(enabled=False),' ""
     '';
 
     dontConfigure = true;
