From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] postgresqlPackages.pltcl: set pname and version instead of name
Date: Mon, 02 Feb 2026 21:27:19 +0000
Message-ID: <486387.patch.151bab3997c0@nixpkgs.nixlore.dev>
In-Reply-To: <486387@nixpkgs.nixlore.dev>
References: <486387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486387/commits/151bab3997c054e2c70d353bf956ee2120c4d27b
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pltcl.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pltcl.nix b/pkgs/servers/sql/postgresql/ext/pltcl.nix
index ab39df762c46..240eb9565d35 100644
--- a/pkgs/servers/sql/postgresql/ext/pltcl.nix
+++ b/pkgs/servers/sql/postgresql/ext/pltcl.nix
@@ -13,7 +13,8 @@ let
       pkgs = f tclPackages;
       paths = lib.concatMapStringsSep " " (pkg: "${pkg}/lib") pkgs;
       finalPackage = buildEnv {
-        name = "${postgresql.pname}-pltcl-${postgresql.version}";
+        pname = "${postgresql.pname}-pltcl";
+        inherit (postgresql) version;
         paths = [ postgresql.pltcl ];
         passthru = {
           inherit withPackages;
