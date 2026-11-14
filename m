From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pglite_fusion: fix build
Date: Sat, 14 Nov 2026 18:02:09 +0000
Message-ID: <588290.patch.026515a24b3a@nixpkgs.nixlore.dev>
In-Reply-To: <588290@nixpkgs.nixlore.dev>
References: <588290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588290/commits/026515a24b3a3881741d8220466f6579222c30d8
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZHF #584347
Failing Hydra build: https://hydra.nixos.org/build/353067093
---
 pkgs/servers/sql/postgresql/ext/pglite_fusion.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/ext/pglite_fusion.nix b/pkgs/servers/sql/postgresql/ext/pglite_fusion.nix
index 46577a5f38d9..cd2f25bfa0bd 100644
--- a/pkgs/servers/sql/postgresql/ext/pglite_fusion.nix
+++ b/pkgs/servers/sql/postgresql/ext/pglite_fusion.nix
@@ -6,6 +6,8 @@
   nix-update-script,
   postgresql,
   postgresqlTestExtension,
+  pkg-config,
+  sqlite,
 }:
 buildPgrxExtension (finalAttrs: {
   inherit postgresql;
@@ -26,6 +28,9 @@ buildPgrxExtension (finalAttrs: {
   # pgrx tests try to install the extension into the postgresql nix store
   doCheck = false;
 
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ sqlite ];
+
   passthru.updateScript = nix-update-script { };
 
   passthru.tests.extension = postgresqlTestExtension {
