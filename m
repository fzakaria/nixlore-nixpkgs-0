From: "nuclearcanopy" <git_l7a153rj3z@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bemenu: fix license to reflect upstream dual-licensing
Date: Mon, 26 Oct 2026 22:26:02 +0000
Message-ID: <579414.patch.6e1feae9b8d9@nixpkgs.nixlore.dev>
In-Reply-To: <579414@nixpkgs.nixlore.dev>
References: <579414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579414/commits/6e1feae9b8d9b30430799045fa33f3be5dc43ded
X-GitHub-Login: nuclearcanopy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream ships LICENSE-CLIENT (GPLv3+, client binaries) and LICENSE-LIB
(LGPLv3+, libbemenu and bindings) separately; meta.license only listed
gpl3Plus.

Assisted-by: Claude Code, claude-sonnet-5
---
 pkgs/by-name/be/bemenu/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/be/bemenu/package.nix b/pkgs/by-name/be/bemenu/package.nix
index 37d749a086a7..10aa5626edb4 100644
--- a/pkgs/by-name/be/bemenu/package.nix
+++ b/pkgs/by-name/be/bemenu/package.nix
@@ -89,7 +89,10 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://github.com/Cloudef/bemenu";
     description = "Dynamic menu library and client program inspired by dmenu";
-    license = lib.licenses.gpl3Plus;
+    license = with lib.licenses; [
+      gpl3Plus # client program(s) and other sources
+      lgpl3Plus # libbemenu and bindings
+    ];
     maintainers = with lib.maintainers; [ crertel ];
     mainProgram = "bemenu";
     platforms = with lib.platforms; linux ++ darwin;
