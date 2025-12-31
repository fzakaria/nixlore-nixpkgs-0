From: "Kirk Sweeney" <kirk@cntd.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fix: adds hooks and install
Date: Wed, 31 Dec 2025 02:05:58 +0000
Message-ID: <475464.patch.40a42a9342a1@nixpkgs.nixlore.dev>
In-Reply-To: <475464@nixpkgs.nixlore.dev>
References: <475464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475464/commits/40a42a9342a142836b1fa30d8ebe39beaf1446cd
X-GitHub-Login: kirksw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-pass-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/proton-pass-cli/package.nix b/pkgs/by-name/pr/proton-pass-cli/package.nix
index 53b920ed89ac..a840d9bd3a0b 100644
--- a/pkgs/by-name/pr/proton-pass-cli/package.nix
+++ b/pkgs/by-name/pr/proton-pass-cli/package.nix
@@ -43,11 +43,9 @@ stdenv.mkDerivation (finalAttrs: {
   dontConfigure = true;
 
   installPhase = ''
-    mkdir -p $out/bin
-    cp $src $out/bin/pass-cli
-    chmod +x $out/bin/pass-cli
+    runHook preInstall
 
-    # add dependencies
+    install -Dm755 $src $out/bin/pass-cli
     wrapProgram $out/bin/pass-cli \
       --prefix PATH : ${
         lib.makeBinPath [
@@ -55,6 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
           curl
         ]
       }
+
+    runHook postInstall
   '';
 
   passthru = {
