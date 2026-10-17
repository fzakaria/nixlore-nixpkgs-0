From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bazarr: fix shellcheck issues
Date: Sat, 17 Oct 2026 08:26:08 +0000
Message-ID: <575175.patch.68e25c933a47@nixpkgs.nixlore.dev>
In-Reply-To: <575175@nixpkgs.nixlore.dev>
References: <575175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575175/commits/68e25c933a47a46ca899c8bcd0b5ba8eceb687e6
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/bazarr.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/bazarr.nix b/nixos/modules/services/misc/bazarr.nix
index 34a2ff1fe160..7e29c0817ef8 100644
--- a/nixos/modules/services/misc/bazarr.nix
+++ b/nixos/modules/services/misc/bazarr.nix
@@ -48,7 +48,7 @@ let
     if lib.isList value then lib.imap0 (i: f "${id}.${toString i}") value else f id value;
 
   secretFiles = lib.flip lib.pipe [
-    (mapSecret (id: _: "--rawfile ${id} $CREDENTIALS_DIRECTORY/${id}"))
+    (mapSecret (id: _: ''--rawfile ${id} "$CREDENTIALS_DIRECTORY"/${id}''))
     toString
   ];
   secretTemplate = lib.flip lib.pipe [
