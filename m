From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ddclient: fix missing 'password=' config key
Date: Sat, 06 Dec 2025 10:37:01 +0000
Message-ID: <468377.patch.07b025a452a6@nixpkgs.nixlore.dev>
In-Reply-To: <468377@nixpkgs.nixlore.dev>
References: <468377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468377/commits/07b025a452a65cb3b0efd4db602a232e84896c8d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `password=` prefix was missing for the `protocol == nsupdate` and
`secretsFile != null` cases. As a result, there's a line in the
generated config file containing only the path to the secrets file / the
`secrets_placeholder`, which `ddclient` interprets as a hostname for
which to update a DNS entry, which won't work for obvious reasons.

(cherry picked from commit 1af18e36bfdd7364e81a2e31e1807b875bcb4202)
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
