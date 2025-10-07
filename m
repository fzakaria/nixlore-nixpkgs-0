From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pixelfed: remove X-XSS-Protection header
Date: Tue, 07 Oct 2025 18:08:04 +0000
Message-ID: <449589.patch.47a029361763@nixpkgs.nixlore.dev>
In-Reply-To: <449589@nixpkgs.nixlore.dev>
References: <449589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449589/commits/47a029361763cb53e73f232229a65423b3cab1d5
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not recommended to set it, per OWASP, as it can actually introduce
security issues

https://owasp.org/www-project-secure-headers/#x-xss-protection
---
 nixos/modules/services/web-apps/pixelfed.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
index 95661ff3852e..885116eebc34 100644
--- a/nixos/modules/services/web-apps/pixelfed.nix
+++ b/nixos/modules/services/web-apps/pixelfed.nix
@@ -524,7 +524,6 @@ in
           '';
           extraConfig = ''
             add_header X-Frame-Options "SAMEORIGIN";
-            add_header X-XSS-Protection "1; mode=block";
             add_header X-Content-Type-Options "nosniff";
             index index.html index.htm index.php;
             error_page 404 /index.php;
