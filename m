From: "Vladislav Grechannik" <vgrechannik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lk-jwt-service: fix deprecated envvar
Date: Sun, 21 Dec 2025 15:46:07 +0000
Message-ID: <472983.patch.c99b4f958b78@nixpkgs.nixlore.dev>
In-Reply-To: <472983@nixpkgs.nixlore.dev>
References: <472983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472983/commits/c99b4f958b781469a6419831a8ab71f6e95cf51a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b50fb0fd52f4ddfe63db6fafae64e3797fe8eaab)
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
 
