From: "Vladislav Grechannik" <vgrechannik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lk-jwt-service: fix deprecated envvar
Date: Fri, 19 Dec 2025 16:28:57 +0000
Message-ID: <472440.patch.b50fb0fd52f4@nixpkgs.nixlore.dev>
In-Reply-To: <472440@nixpkgs.nixlore.dev>
References: <472440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472440/commits/b50fb0fd52f4ddfe63db6fafae64e3797fe8eaab
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/lk-jwt-service.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
index 2be1fe806d5c..6adc0465e9df 100644
--- a/nixos/modules/services/matrix/lk-jwt-service.nix
+++ b/nixos/modules/services/matrix/lk-jwt-service.nix
@@ -50,7 +50,7 @@ in
       after = [ "network-online.target" ];
       environment = {
         LIVEKIT_URL = cfg.livekitUrl;
-        LIVEKIT_JWT_PORT = toString cfg.port;
+        LIVEKIT_JWT_BIND = ":${toString cfg.port}";
         LIVEKIT_KEY_FILE = "/run/credentials/lk-jwt-service.service/livekit-secrets";
       };
 
