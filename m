From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] szurubooru: expose szurubooru.tests
Date: Sat, 11 Oct 2025 23:42:26 +0000
Message-ID: <451178.patch.e2cc76db01b0@nixpkgs.nixlore.dev>
In-Reply-To: <451178@nixpkgs.nixlore.dev>
References: <451178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451178/commits/e2cc76db01b0528a04558e2c65698b2328f89972
X-GitHub-Login: anpandey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/szurubooru/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/szurubooru/default.nix b/pkgs/servers/web-apps/szurubooru/default.nix
index 22da5573b36c..ebafb8a99a33 100644
--- a/pkgs/servers/web-apps/szurubooru/default.nix
+++ b/pkgs/servers/web-apps/szurubooru/default.nix
@@ -14,7 +14,8 @@ let
   };
 in
 
-lib.recurseIntoAttrs {
+lib.recurseIntoAttrs rec {
   client = callPackage ./client.nix { inherit src version; };
   server = callPackage ./server.nix { inherit src version; };
+  inherit (server) tests;
 }
