From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] t3code: use the desktop launcher for t3code:// links
Date: Mon, 16 Nov 2026 19:10:39 +0000
Message-ID: <589125.patch.81e1cdeb74da@nixpkgs.nixlore.dev>
In-Reply-To: <589125@nixpkgs.nixlore.dev>
References: <589125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589125/commits/81e1cdeb74da7dc2344c83bc8e22b3bc33c94768
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6-Astra)
---
 pkgs/by-name/t3/t3code/package.nix   | 11 +++++++++--
 pkgs/by-name/t3/t3code/unwrapped.nix |  2 ++
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
index 2391b3c2f315..5e798b615ed5 100644
--- a/pkgs/by-name/t3/t3code/package.nix
+++ b/pkgs/by-name/t3/t3code/package.nix
@@ -90,9 +90,16 @@ symlinkJoin {
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
-  postBuild = lib.optionalString (wrapperArgs != [ ]) ''
+  postBuild = ''
     for program in "$out/bin"/*; do
-      wrapProgram "$program" ${lib.escapeShellArgs wrapperArgs}
+      if [[ "$(basename "$program")" == t3code-desktop ]]; then
+        wrapProgram "$program" ${lib.escapeShellArgs wrapperArgs} \
+          --set-default T3CODE_DESKTOP_LAUNCHER_PATH "$out/bin/t3code-desktop"
+      ${lib.optionalString (wrapperArgs != [ ]) ''
+        else
+          wrapProgram "$program" ${lib.escapeShellArgs wrapperArgs}
+      ''}
+      fi
     done
   '';
 
diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index 8dceef654d2f..d0895e0999a9 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -202,6 +202,7 @@ stdenv.mkDerivation (
 
       makeWrapper ${lib.getExe electron} "$out"/bin/t3code-desktop \
         --add-flags "$out"/libexec/t3code/apps/desktop \
+        --set-default T3CODE_DESKTOP_LAUNCHER_PATH "$out/bin/t3code-desktop" \
         --inherit-argv0
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
@@ -274,6 +275,7 @@ stdenv.mkDerivation (
         icon = "t3code";
         startupWMClass = "com.t3tools.T3Code";
         categories = [ "Development" ];
+        mimeTypes = [ "x-scheme-handler/t3code" ];
       })
     ];
 
