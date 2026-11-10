From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] powerdns-admin: 2026.08.1 -> 2026.11.3
Date: Tue, 10 Nov 2026 12:36:29 +0000
Message-ID: <586072.patch.43d82b88c852@nixpkgs.nixlore.dev>
In-Reply-To: <586072@nixpkgs.nixlore.dev>
References: <586072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586072/commits/43d82b88c852297324abcfdf515904b65d35dc67
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/powerdns-admin/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/powerdns-admin/package.nix b/pkgs/by-name/po/powerdns-admin/package.nix
index 88b025b4f043..3f63c7ce9895 100644
--- a/pkgs/by-name/po/powerdns-admin/package.nix
+++ b/pkgs/by-name/po/powerdns-admin/package.nix
@@ -11,12 +11,12 @@
 
 let
   pname = "powerdns-admin";
-  version = "2026.08.1";
+  version = "2026.11.3";
   src = fetchFromGitHub {
     owner = "PowerDNS-Admin";
     repo = "PowerDNS-Admin";
     tag = "v${version}";
-    hash = "sha256-henbXspZfO8n0V0v63/7nOO5s01f5c7QMtcseeBFKVY=";
+    hash = "sha256-y/330O0AwHdbBK1bZQ3LbarLPgy932Bn0Qm0oL5tZBw=";
   };
 
   inherit (yarn-berry_4-fetcher) fetchYarnBerryDeps yarnBerryConfigHook;
@@ -97,6 +97,7 @@ let
         mv node_modules powerdnsadmin/static/node_modules
       fi
 
+      PDA_ALLOW_INSECURE_SECRETS=1 \
       SESSION_TYPE=filesystem \
       SQLALCHEMY_DATABASE_URI="sqlite:///:memory:" \
       FLASK_APP=./powerdnsadmin/__init__.py \
