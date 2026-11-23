From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtorrent-rasterbar-2_0_x: limit update script to 2.0.x
Date: Mon, 23 Nov 2026 17:04:37 +0000
Message-ID: <592194.patch.7c7924bc8f8a@nixpkgs.nixlore.dev>
In-Reply-To: <592194@nixpkgs.nixlore.dev>
References: <592194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592194/commits/7c7924bc8f8a4182e8f56fe8f74d0c0155040ab1
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix b/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix
index 5ea5add7d90a..1adeeb470608 100644
--- a/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix
+++ b/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix
@@ -87,7 +87,12 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "python-bindings" true)
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^v(2\\.0\\.[0-9]+)$"
+    ];
+  };
 
   meta = {
     homepage = "https://libtorrent.org/";
