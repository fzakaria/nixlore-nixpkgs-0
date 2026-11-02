From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/55] discourse: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:27 +0000
Message-ID: <582104.patch.d74805590308@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/d748055903087c075eed8f162eb85bcd79f1d0f8
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/discourse/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
index 56a6e3732143..c4b540dbc8a8 100644
--- a/pkgs/servers/web-apps/discourse/default.nix
+++ b/pkgs/servers/web-apps/discourse/default.nix
@@ -361,6 +361,7 @@ let
     };
 
     nativeBuildInputs = runtimeDeps ++ [
+      cacert
       (postgresql.withPackages (ps: [
         ps.pgvector
       ]))
@@ -425,7 +426,6 @@ let
       # Patch before running postinstall hook script
       patchShebangs node_modules/
       patchShebangs --build frontend/
-      export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
 
       redis-server >/dev/null &
 
