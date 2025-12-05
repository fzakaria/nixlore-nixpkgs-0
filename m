From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ddclient: fix missing 'password=' config key
Date: Fri, 05 Dec 2025 10:01:57 +0000
Message-ID: <468051.patch.1af18e36bfdd@nixpkgs.nixlore.dev>
In-Reply-To: <468051@nixpkgs.nixlore.dev>
References: <468051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468051/commits/1af18e36bfdd7364e81a2e31e1807b875bcb4202
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `password=` prefix was missing for the `protocol == nsupdate` and
`secretsFile != null` cases. As a result, there's a line in the
generated config file containing only the path to the secrets file / the
`secrets_placeholder`, which `ddclient` interprets as a hostname for
which to update a DNS entry, which won't work for obvious reasons.
---
 nixos/modules/services/networking/ddclient.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/ddclient.nix b/nixos/modules/services/networking/ddclient.nix
index 773387939a7c..826e387383a6 100644
--- a/nixos/modules/services/networking/ddclient.nix
+++ b/nixos/modules/services/networking/ddclient.nix
@@ -20,11 +20,11 @@ let
     ${lib.optionalString (cfg.username != "") "login=${cfg.username}"}
     ${
       if cfg.protocol == "nsupdate" then
-        "/run/${RuntimeDirectory}/ddclient.key"
+        "password=/run/${RuntimeDirectory}/ddclient.key"
       else if (cfg.passwordFile != null) then
         "password=@password_placeholder@"
       else if (cfg.secretsFile != null) then
-        "@secrets_placeholder@"
+        "password=@secrets_placeholder@"
       else
         ""
     }
