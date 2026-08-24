From: "Ulises Britos" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] t3code: wrap desktop launcher only once
Date: Mon, 24 Aug 2026 02:05:27 +0000
Message-ID: <555921.patch.4733b13e97f4@nixpkgs.nixlore.dev>
In-Reply-To: <555921@nixpkgs.nixlore.dev>
References: <555921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555921/commits/4733b13e97f44b4faa4de380897404dd44e16061
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/t3/t3code/package.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
index c19dcf2704ba..ad4b5de19876 100644
--- a/pkgs/by-name/t3/t3code/package.nix
+++ b/pkgs/by-name/t3/t3code/package.nix
@@ -87,15 +87,17 @@ symlinkJoin {
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
-  postBuild =
-    lib.optionalString (wrapperArgs != [ ]) ''
-      for program in "$out/bin"/*; do
-        wrapProgram "$program" ${lib.escapeShellArgs wrapperArgs}
-      done
-    ''
-    + lib.optionalString stdenv.hostPlatform.isLinux ''
-      wrapProgram "$out/bin/t3code-desktop" --set T3CODE_DESKTOP_LAUNCHER_PATH "$out/bin/t3code-desktop"
-    '';
+  postBuild = lib.optionalString (wrapperArgs != [ ]) ''
+    for program in "$out/bin"/*; do
+      args=( ${lib.escapeShellArgs wrapperArgs} )
+      ${lib.optionalString stdenv.hostPlatform.isLinux ''
+        if [[ "$program" == "$out/bin/t3code-desktop" ]]; then
+          args+=( --set-default T3CODE_DESKTOP_LAUNCHER_PATH "$program" )
+        fi
+      ''}
+      wrapProgram "$program" "''${args[@]}"
+    done
+  '';
 
   passthru = {
     unwrapped = t3code-unwrapped;
