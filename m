From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libre-bodoni: build from source
Date: Mon, 22 Jun 2026 22:29:13 +0000
Message-ID: <534408.patch.0329fb62829c@nixpkgs.nixlore.dev>
In-Reply-To: <534408@nixpkgs.nixlore.dev>
References: <534408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534408/commits/0329fb62829cd13512d2260c2cd774628ddd1241
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libre-bodoni/package.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libre-bodoni/package.nix b/pkgs/by-name/li/libre-bodoni/package.nix
index 686b24e4a24a..04529fd86bf6 100644
--- a/pkgs/by-name/li/libre-bodoni/package.nix
+++ b/pkgs/by-name/li/libre-bodoni/package.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   fetchFromGitHub,
   installFonts,
+  python3Packages,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -22,7 +23,23 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-wqdeJ0prag8BbT3hhXmSUk4X170ytSwPaJHBHMQH7bo=";
   };
 
-  nativeBuildInputs = [ installFonts ];
+  env.PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION = "python";
+
+  nativeBuildInputs = [
+    python3Packages.gftools
+    installFonts
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    # clean out the prebuilt files
+    rm -r fonts
+    gftools builder sources/config.yaml
+    runHook postBuild
+  '';
+
+  dontUseNinjaBuild = true;
+  dontUseNinjaInstall = true;
 
   preInstall = ''
     rm -r old
