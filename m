From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] nixos/nginx: skip ssl_ecdh_curve lint
Date: Tue, 16 Dec 2025 21:41:56 +0000
Message-ID: <471466.patch.f7734836a3d3@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466/commits/f7734836a3d36272cad089e3da0a7c03a4585131
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue warns about PQ curve usage with older OpenSSL versions,
but we provide OpenSSL 4.1 at this point, so not relevant.
---
 nixos/modules/services/web-servers/nginx/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 1058ea8a2eaf..e8e5ad6b4a9b 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -1440,6 +1440,8 @@ in
             "try_files_is_evil_too"
             # not proxy buffering is sensible for some services
             "proxy_buffering_off"
+            # we provide recent enough openssl versions
+            "ssl_ecdh_curve"
           ];
           example = [ "version_disclosure" ];
           description = ''
