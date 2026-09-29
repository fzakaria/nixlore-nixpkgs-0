From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] syncthing: add missing tests to passthru
Date: Tue, 29 Sep 2026 12:45:11 +0000
Message-ID: <568245.patch.d09e20a5c8aa@nixpkgs.nixlore.dev>
In-Reply-To: <568245@nixpkgs.nixlore.dev>
References: <568245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568245/commits/d09e20a5c8aac463e385b2deacef10cb039cc71c
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`syncthing-defaults` and `syncthing-many-devices` weren't included in
`syncthing.passthru.tests` for no clear reason.  They're testing
Syncthing behaviour, so they should be tested as part of Syncthing.  Add
them to the list of tests.
---
 pkgs/by-name/sy/syncthing/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sy/syncthing/package.nix b/pkgs/by-name/sy/syncthing/package.nix
index 47877bd5014d..fd564d8aec2e 100644
--- a/pkgs/by-name/sy/syncthing/package.nix
+++ b/pkgs/by-name/sy/syncthing/package.nix
@@ -100,10 +100,12 @@ buildGoModule (finalAttrs: {
     tests = {
       inherit (nixosTests)
         syncthing
+        syncthing-defaults
         syncthing-folders
         syncthing-guiPassword
         syncthing-guiPasswordFile
         syncthing-init
+        syncthing-many-devices
         syncthing-no-settings
         syncthing-relay
         ;
