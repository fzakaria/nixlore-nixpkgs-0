From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gerrit: Make sure network is fully configured before starting
Date: Mon, 11 Aug 2025 19:09:20 +0000
Message-ID: <432902.patch.d03a951f5173@nixpkgs.nixlore.dev>
In-Reply-To: <432902@nixpkgs.nixlore.dev>
References: <432902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432902/commits/d03a951f5173c25696798182872bafd6118601cd
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/web-apps/gerrit.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/gerrit.nix b/nixos/modules/services/web-apps/gerrit.nix
index f171ea8688ec..f9e367e53282 100644
--- a/nixos/modules/services/web-apps/gerrit.nix
+++ b/nixos/modules/services/web-apps/gerrit.nix
@@ -180,8 +180,9 @@ in
       requires = [ "gerrit.socket" ];
       after = [
         "gerrit.socket"
-        "network.target"
+        "network-online.target"
       ];
+      wants = [ "network-online.target" ];
 
       path = [
         gerrit-cli
