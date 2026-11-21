From: "RTUnreal" <unreal@rtinf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql.withPackages: passthrough meta
Date: Sat, 21 Nov 2026 21:54:01 +0000
Message-ID: <591490.patch.13c2e397449c@nixpkgs.nixlore.dev>
In-Reply-To: <591490@nixpkgs.nixlore.dev>
References: <591490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591490/commits/13c2e397449c3cd1e2341501f7622bb235cf381d
X-GitHub-Login: RTUnreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/wrapper.nix b/pkgs/servers/sql/postgresql/wrapper.nix
index dbdfb136a2b5..b860233004e7 100644
--- a/pkgs/servers/sql/postgresql/wrapper.nix
+++ b/pkgs/servers/sql/postgresql/wrapper.nix
@@ -21,7 +21,7 @@ let
 in
 buildEnv (finalAttrs: {
   pname = "${postgresql.pname}-and-plugins";
-  inherit (postgresql) version;
+  inherit (postgresql) version meta;
   paths = installedExtensions ++ [
     # consider keeping in-sync with `postBuild` below
     postgresql
