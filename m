From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] nixos/nginx: allow 'proxy_buffering off' in gixy checks
Date: Tue, 16 Dec 2025 21:41:51 +0000
Message-ID: <471466.patch.04f57bbdd000@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466/commits/04f57bbdd0009d335ef837c174c77be95f23a19a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index d0d9d0b83838..1058ea8a2eaf 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -1438,6 +1438,8 @@ in
             "default_server_flag"
             # open_file_cache vs stat syscalls
             "try_files_is_evil_too"
+            # not proxy buffering is sensible for some services
+            "proxy_buffering_off"
           ];
           example = [ "version_disclosure" ];
           description = ''
