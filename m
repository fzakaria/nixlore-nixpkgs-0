From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/canaille: actually restart on config file change
Date: Mon, 22 Jun 2026 12:13:54 +0000
Message-ID: <534234.patch.6a66dea2a943@nixpkgs.nixlore.dev>
In-Reply-To: <534234@nixpkgs.nixlore.dev>
References: <534234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534234/commits/6a66dea2a94337c4beec1abcd038a5f85b984472
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/canaille.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/canaille.nix b/nixos/modules/services/security/canaille.nix
index d01759c7fd89..cddd794a86c3 100644
--- a/nixos/modules/services/security/canaille.nix
+++ b/nixos/modules/services/security/canaille.nix
@@ -327,7 +327,9 @@ in
             'canaille:create_app()'
         '';
       };
-      restartTriggers = [ "/etc/canaille/config.toml" ];
+      restartTriggers = [
+        config.environment.etc."canaille/config.toml".source
+      ];
     };
 
     systemd.sockets.canaille = {
