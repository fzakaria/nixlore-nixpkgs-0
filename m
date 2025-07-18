From: "Richard J. Acton" <richardjacton@richardjacton.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ia-writer-duospace: unstable-2018-07-21 -> 0-unstable-2023-06-17
Date: Fri, 18 Jul 2025 07:40:34 +0000
Message-ID: <426310.patch.cf5f58cb7671@nixpkgs.nixlore.dev>
In-Reply-To: <426310@nixpkgs.nixlore.dev>
References: <426310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426310/commits/cf5f58cb7671ebdfa1a8fd1a784d63eb77bcb54f
X-GitHub-Login: RichardJActon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ia/ia-writer-duospace/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ia/ia-writer-duospace/package.nix b/pkgs/by-name/ia/ia-writer-duospace/package.nix
index 8cceaa95c5fb..c5ecc5aab4f9 100644
--- a/pkgs/by-name/ia/ia-writer-duospace/package.nix
+++ b/pkgs/by-name/ia/ia-writer-duospace/package.nix
@@ -6,29 +6,29 @@
 
 stdenvNoCC.mkDerivation {
   pname = "ia-writer-duospace";
-  version = "0-unstable-2018-07-21";
+  version = "0-unstable-2023-06-16";
 
   src = fetchFromGitHub {
     owner = "iaolo";
     repo = "iA-Fonts";
-    rev = "55edf60f544078ab1e14987bc67e9029a200e0eb";
-    hash = "sha256-/ifzOScILLuFkjFIgpy0ArCcelgealbpypKvZ46xApU=";
+    rev = "f32c04c3058a75d7ce28919ce70fe8800817491b";
+    hash = "sha256-2T165nFfCzO65/PIHauJA//S+zug5nUwPcg8NUEydfc=";
   };
 
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/share/fonts/opentype
-    cp "iA Writer Duospace/OTF (Mac)/"*.otf $out/share/fonts/opentype/
+    mkdir -p $out/share/fonts/truetype
+    cp iA\ Writer\ Duo/Variable/*.ttf $out/share/fonts/truetype
 
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "iA Writer Duospace Typeface";
     homepage = "https://ia.net/topics/in-search-of-the-perfect-writing-font";
-    license = licenses.ofl;
-    platforms = platforms.all;
-    maintainers = [ ];
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.richardjacton ];
   };
 }
