From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mariadb_{106,1011}: fix build with CMake 4
Date: Thu, 18 Sep 2025 23:14:23 +0000
Message-ID: <444160.patch.51caf3bd6332@nixpkgs.nixlore.dev>
In-Reply-To: <444160@nixpkgs.nixlore.dev>
References: <444160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444160/commits/51caf3bd633284dab05c97405d76cc6c86e0265b
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/mariadb/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 014b85a1f7ed..f02c9c579df9 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -310,6 +310,10 @@ let
             "-DWITHOUT_FEDERATED=1"
             "-DWITHOUT_TOKUDB=1"
           ]
+          ++ lib.optionals (lib.versionOlder version "11.4") [
+            # Fix the build with CMake 4.
+            "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+          ]
           ++ lib.optionals withNuma [
             "-DWITH_NUMA=ON"
           ]
