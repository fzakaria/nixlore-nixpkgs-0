From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] jadx: add coreutils to path for sed
Date: Fri, 22 Aug 2025 17:25:18 +0000
Message-ID: <435936.patch.fc3b503996cb@nixpkgs.nixlore.dev>
In-Reply-To: <435936@nixpkgs.nixlore.dev>
References: <435936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435936/commits/fc3b503996cbb36d7d1e1d52af4ed424313e4047
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jadx/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ja/jadx/package.nix b/pkgs/by-name/ja/jadx/package.nix
index 2979e364e1dc..5b6313ec1a6c 100644
--- a/pkgs/by-name/ja/jadx/package.nix
+++ b/pkgs/by-name/ja/jadx/package.nix
@@ -5,6 +5,7 @@
   gradle_8,
   jdk,
   quark-engine,
+  coreutils,
   makeBinaryWrapper,
   librsvg,
   makeDesktopItem,
@@ -61,7 +62,12 @@ stdenv.mkDerivation (finalAttrs: {
       cp build/jadx/bin/$prog $out/bin
       wrapProgram $out/bin/$prog \
         --set JAVA_HOME ${jdk.home} \
-        --prefix PATH : "${lib.makeBinPath [ quark-engine ]}"
+        --prefix PATH : "${
+          lib.makeBinPath [
+            quark-engine
+            coreutils
+          ]
+        }"
     done
 
     for size in 16 32 48; do
