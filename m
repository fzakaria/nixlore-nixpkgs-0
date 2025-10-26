From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/34] fcitx5: lib.flatten map -> lib.concatMap
Date: Sun, 26 Oct 2025 11:13:14 +0000
Message-ID: <455788.patch.88bb48bf6bc5@nixpkgs.nixlore.dev>
In-Reply-To: <455788@nixpkgs.nixlore.dev>
References: <455788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455788/commits/88bb48bf6bc59e5cb2ddf23df3b1444704b79834
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/fcitx5/with-addons.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/fcitx5/with-addons.nix b/pkgs/tools/inputmethods/fcitx5/with-addons.nix
index b8063ec9e452..ca9e8f67b65a 100644
--- a/pkgs/tools/inputmethods/fcitx5/with-addons.nix
+++ b/pkgs/tools/inputmethods/fcitx5/with-addons.nix
@@ -33,7 +33,7 @@ symlinkJoin {
       --suffix XDG_DATA_DIRS : "$out/share" \
       --suffix PATH : "$out/bin" \
       --suffix LD_LIBRARY_PATH : "${
-        lib.makeLibraryPath (lib.flatten (map (x: x.extraLdLibraries or [ ]) addons))
+        lib.makeLibraryPath (lib.concatMap (x: x.extraLdLibraries or [ ]) addons)
       }"
 
     ${lib.optionalString withConfigtool ''
