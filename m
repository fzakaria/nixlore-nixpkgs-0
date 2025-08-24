From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] postgres: fix postgresqlWithPackages loading in postgresqlTestExtension
Date: Sun, 24 Aug 2025 20:15:38 +0000
Message-ID: <436566.patch.71e842ab8a51@nixpkgs.nixlore.dev>
In-Reply-To: <436566@nixpkgs.nixlore.dev>
References: <436566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436566/commits/71e842ab8a513ad16c72895750737ae6b00ab473
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

postgresqlTestExtension doesn't get postgres tooling on PATH and
only gets $dev output.
---
 pkgs/servers/sql/postgresql/generic.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 028722c5aff1..89a7cd4e9730 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -665,8 +665,8 @@ let
             ''
               wrapProgram "$out/bin/postgres" ${lib.concatStringsSep " " args}
 
-              mkdir -p "$dev/nix-support"
-              substitute "${lib.getDev postgresql}/nix-support/pg_config.env" "$dev/nix-support/pg_config.env" \
+              mkdir -p "$out/nix-support"
+              substitute "${lib.getDev postgresql}/nix-support/pg_config.env" "$out/nix-support/pg_config.env" \
                 --replace-fail "${postgresql}" "$out" \
                 --replace-fail "${postgresql.man}" "$out"
             '';
@@ -714,7 +714,6 @@ let
             # buildEnv doesn't support passing `outputs`, so going via overrideAttrs.
             outputs = [
               "out"
-              "dev"
             ];
           };
     in
