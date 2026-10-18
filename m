From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/ntfy-sh: use mkDefault for nginx enable and forceSSL
Date: Sun, 18 Oct 2026 18:13:32 +0000
Message-ID: <575693.patch.ecb2511f4bd8@nixpkgs.nixlore.dev>
In-Reply-To: <575693@nixpkgs.nixlore.dev>
References: <575693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575693/commits/ecb2511f4bd89f33000ac49a6cbba3736bcdfd86
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/ntfy-sh.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
index 205f8e00f968..1ab23923ff84 100644
--- a/nixos/modules/services/misc/ntfy-sh.nix
+++ b/nixos/modules/services/misc/ntfy-sh.nix
@@ -148,9 +148,10 @@ in
       };
 
       services.nginx = lib.mkIf cfg.nginx.enable {
-        enable = true;
+        enable = lib.mkDefault true;
+
         virtualHosts."${cfg.nginx.virtualHost}" = {
-          forceSSL = true;
+          forceSSL = lib.mkDefault true;
 
           locations."/" = {
             proxyPass = "http://[::1]:${toString cfg.nginx.port}";
