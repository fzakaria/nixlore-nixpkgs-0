From: "FlashOnFire_" <flashonfire.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-matter-server: fix cross compilation
Date: Wed, 10 Jun 2026 08:04:58 +0000
Message-ID: <530258.patch.629fd19ac0e5@nixpkgs.nixlore.dev>
In-Reply-To: <530258@nixpkgs.nixlore.dev>
References: <530258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530258/commits/629fd19ac0e519f212fb029f8642de7ccef4bf3e
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/python-matter-server/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-matter-server/default.nix b/pkgs/development/python-modules/python-matter-server/default.nix
index aa281e827af9..94d07f9c1e44 100644
--- a/pkgs/development/python-modules/python-matter-server/default.nix
+++ b/pkgs/development/python-modules/python-matter-server/default.nix
@@ -51,7 +51,7 @@ let
   # built, then python-matter-server is built again with the dashboard.
   matterServerDashboard =
     let
-      pythonWithChip = python.withPackages (ps: [
+      pythonWithChip = python.pythonOnBuildForHost.withPackages (ps: [
         ps.home-assistant-chip-clusters
         (ps.python-matter-server.override { withDashboard = false; })
       ]);
