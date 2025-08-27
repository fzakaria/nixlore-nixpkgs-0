From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anki-sync-server: fix on darwin
Date: Wed, 27 Aug 2025 16:35:47 +0000
Message-ID: <437574.patch.52e849905b0d@nixpkgs.nixlore.dev>
In-Reply-To: <437574@nixpkgs.nixlore.dev>
References: <437574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437574/commits/52e849905b0d419abb306efe64af865cc05930f8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/anki/sync-server.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/anki/sync-server.nix b/pkgs/games/anki/sync-server.nix
index 0bfb6a85462d..826ff0c21135 100644
--- a/pkgs/games/anki/sync-server.nix
+++ b/pkgs/games/anki/sync-server.nix
@@ -39,6 +39,8 @@ rustPlatform.buildRustPackage {
 
   env.PROTOC = lib.getExe buildPackages.protobuf;
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Standalone official anki sync server";
     homepage = "https://apps.ankiweb.net";
