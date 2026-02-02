From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] postgresqlPackages.plpython3: set pname and version instead of name
Date: Mon, 02 Feb 2026 21:27:18 +0000
Message-ID: <486387.patch.62485112ebde@nixpkgs.nixlore.dev>
In-Reply-To: <486387@nixpkgs.nixlore.dev>
References: <486387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486387/commits/62485112ebde2ed0d650614453fc7e35b31f6d99
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/plpython3.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/ext/plpython3.nix b/pkgs/servers/sql/postgresql/ext/plpython3.nix
index 01cbde394fbc..b9e6824c8658 100644
--- a/pkgs/servers/sql/postgresql/ext/plpython3.nix
+++ b/pkgs/servers/sql/postgresql/ext/plpython3.nix
@@ -11,7 +11,8 @@ let
     let
       python = python3.withPackages f;
       finalPackage = buildEnv {
-        name = "${postgresql.pname}-plpython3-${postgresql.version}";
+        pname = "${postgresql.pname}-plpython3";
+        inherit (postgresql) version;
         paths = [ postgresql.plpython3 ];
         passthru = {
           inherit withPackages;
