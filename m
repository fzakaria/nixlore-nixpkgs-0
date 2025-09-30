From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/48] nixos/modules/services/networking/syncthing: refactor path type
Date: Tue, 30 Sep 2025 17:03:09 +0000
Message-ID: <447536.patch.f20b7787851e@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/f20b7787851ec05d1d518aa1fae48fda24b49448
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/syncthing.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index aa4d08a7f74a..ccc4ff311d24 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -473,10 +473,12 @@ in
                       path = mkOption {
                         # TODO for release 23.05: allow relative paths again and set
                         # working directory to cfg.dataDir
-                        type = types.str // {
-                          check = x: types.str.check x && (substring 0 1 x == "/" || substring 0 2 x == "~/");
-                          description = types.str.description + " starting with / or ~/";
-                        };
+                        type = types.str.extend (
+                          final: prev: {
+                            check = x: prev.check x && (substring 0 1 x == "/" || substring 0 2 x == "~/");
+                            description = prev.description + " starting with / or ~/";
+                          }
+                        );
                         default = name;
                         description = ''
                           The path to the folder which should be shared.
