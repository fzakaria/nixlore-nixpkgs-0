From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yazi: wrap ya with runtime dependencies
Date: Tue, 18 Aug 2026 15:07:47 +0000
Message-ID: <553962.patch.6f52645fc195@nixpkgs.nixlore.dev>
In-Reply-To: <553962@nixpkgs.nixlore.dev>
References: <553962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553962/commits/6f52645fc1959b810218ac0bea319a8f126b3808
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ya env` resolves dependency executables through PATH. Wrap `ya` with
the same runtime path as `yazi` so packaged optional and extra
dependencies are visible.

(cherry picked from commit e7b8d7a48aa8301ce8c1169e260bb46b521ad0d6)
---
 pkgs/by-name/ya/yazi/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ya/yazi/package.nix b/pkgs/by-name/ya/yazi/package.nix
index 6ba4bc2bc2f7..a124ddcb6032 100644
--- a/pkgs/by-name/ya/yazi/package.nix
+++ b/pkgs/by-name/ya/yazi/package.nix
@@ -111,7 +111,8 @@ runCommand yazi-unwrapped.name
   ''
     mkdir -p "$out/bin"
     ln -s "${yazi-unwrapped}/share" "$out/share"
-    ln -s ${lib.getExe' yazi-unwrapped "ya"} "$out/bin/ya"
+    makeWrapper ${lib.getExe' yazi-unwrapped "ya"} "$out/bin/ya" \
+      --prefix PATH : ${lib.makeBinPath runtimePaths}
     makeWrapper ${lib.getExe' yazi-unwrapped "yazi"} "$out/bin/yazi" \
       --prefix PATH : ${lib.makeBinPath runtimePaths} \
       ${lib.optionalString (configHome != null) "--set YAZI_CONFIG_HOME ${configHome}"}
