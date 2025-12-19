From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/27] mdserve: prepare for structuredAttrs
Date: Fri, 19 Dec 2025 15:54:51 +0000
Message-ID: <472429.patch.ffd5ff15a38d@nixpkgs.nixlore.dev>
In-Reply-To: <472429@nixpkgs.nixlore.dev>
References: <472429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472429/commits/ffd5ff15a38d8aea8da21fb9182853ff656ac954
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdserve/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/md/mdserve/package.nix b/pkgs/by-name/md/mdserve/package.nix
index 3e6ddf1b91c1..087e9ebae6f3 100644
--- a/pkgs/by-name/md/mdserve/package.nix
+++ b/pkgs/by-name/md/mdserve/package.nix
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
     # times out on darwin during nixpkgs-review
-    "--skip test_file_modification_updates_via_websocket"
+    "--skip=test_file_modification_updates_via_websocket"
   ];
 
   passthru.updateScript = nix-update-script { };
