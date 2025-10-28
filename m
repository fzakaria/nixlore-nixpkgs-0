From: "Dimakow" <dimakow@nextstack.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Adjust webdav settings after v5 release
Date: Tue, 28 Oct 2025 19:26:57 +0000
Message-ID: <456544.patch.30a0fe94a34c@nixpkgs.nixlore.dev>
In-Reply-To: <456544@nixpkgs.nixlore.dev>
References: <456544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456544/commits/30a0fe94a34cc19959a5eeba1dc33a3d766dcdac
X-GitHub-Login: dimakow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/hacdias/webdav/issues/162
---
 nixos/modules/services/network-filesystems/webdav.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/webdav.nix b/nixos/modules/services/network-filesystems/webdav.nix
index 656f9c779e90..689bc7b7a257 100644
--- a/nixos/modules/services/network-filesystems/webdav.nix
+++ b/nixos/modules/services/network-filesystems/webdav.nix
@@ -45,9 +45,8 @@ in
           {
               address = "0.0.0.0";
               port = 8080;
-              scope = "/srv/public";
-              modify = true;
-              auth = true;
+              directory = "/srv/public";
+              permissions = "R";
               users = [
                 {
                   username = "{env}ENV_USERNAME";
