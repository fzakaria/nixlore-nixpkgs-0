From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] postgresqlPackages.plperl: set pname and version instead of name
Date: Mon, 02 Feb 2026 21:27:17 +0000
Message-ID: <486387.patch.8badc249e953@nixpkgs.nixlore.dev>
In-Reply-To: <486387@nixpkgs.nixlore.dev>
References: <486387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486387/commits/8badc249e953cc08d473e00f573c123c388d185e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/plperl.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/ext/plperl.nix b/pkgs/servers/sql/postgresql/ext/plperl.nix
index c59758094175..fa9a345097a6 100644
--- a/pkgs/servers/sql/postgresql/ext/plperl.nix
+++ b/pkgs/servers/sql/postgresql/ext/plperl.nix
@@ -11,7 +11,8 @@ let
     let
       perl' = perl.withPackages f;
       finalPackage = buildEnv {
-        name = "${postgresql.pname}-plperl-${postgresql.version}";
+        pname = "${postgresql.pname}-plperl";
+        inherit (postgresql) version;
         paths = [ postgresql.plperl ];
         passthru = {
           inherit withPackages;
