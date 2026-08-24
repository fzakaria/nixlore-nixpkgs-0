From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/tests/gitea: get maintainers from package
Date: Mon, 24 Aug 2026 16:02:59 +0000
Message-ID: <556119.patch.dfa4aeb1bd5d@nixpkgs.nixlore.dev>
In-Reply-To: <556119@nixpkgs.nixlore.dev>
References: <556119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556119/commits/dfa4aeb1bd5d55db671d94f4a5e868f66cf9bf99
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gitea.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/gitea.nix b/nixos/tests/gitea.nix
index 81177059b171..9a80d610ac48 100644
--- a/nixos/tests/gitea.nix
+++ b/nixos/tests/gitea.nix
@@ -30,10 +30,9 @@ let
     type:
     lib.nameValuePair type (runTest {
       name = "${pkgs.gitea.pname}-${type}";
-      meta.maintainers = with lib.maintainers; [
-        aanderse
-        kolaente
-      ];
+      meta = {
+        inherit (pkgs.gitea.meta) maintainers;
+      };
 
       nodes = {
         server =
