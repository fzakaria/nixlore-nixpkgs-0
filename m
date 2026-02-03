From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayfire-with-plugins: set pname
Date: Tue, 03 Feb 2026 22:34:32 +0000
Message-ID: <486720.patch.fd86090eabef@nixpkgs.nixlore.dev>
In-Reply-To: <486720@nixpkgs.nixlore.dev>
References: <486720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486720/commits/fd86090eabefa252cdc4117442794592dd849c26
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/wayfire/wrapper.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/wayfire/wrapper.nix b/pkgs/applications/window-managers/wayfire/wrapper.nix
index 43831003b6e6..8806cad869df 100644
--- a/pkgs/applications/window-managers/wayfire/wrapper.nix
+++ b/pkgs/applications/window-managers/wayfire/wrapper.nix
@@ -7,7 +7,8 @@
 }:
 
 symlinkJoin {
-  name = "wayfire-wrapped-${lib.getVersion wayfire}";
+  pname = "wayfire-wrapped";
+  inherit (wayfire) version;
 
   nativeBuildInputs = [ makeWrapper ];
 
