From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hello-go: remove redundant postInstall
Date: Wed, 18 Nov 2026 03:41:50 +0000
Message-ID: <589740.patch.988fefa5d350@nixpkgs.nixlore.dev>
In-Reply-To: <589740@nixpkgs.nixlore.dev>
References: <589740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589740/commits/988fefa5d3503ad1c36fd0cc53e7bce2f77f473d
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hello-go/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/he/hello-go/package.nix b/pkgs/by-name/he/hello-go/package.nix
index 68285ff149bc..bdfcc57b5641 100644
--- a/pkgs/by-name/he/hello-go/package.nix
+++ b/pkgs/by-name/he/hello-go/package.nix
@@ -12,11 +12,6 @@ buildGoModule {
 
   env.CGO_ENABLED = 0;
 
-  # go installs binary into $out/bin/$GOOS_$GOARCH/hello-go in cross compilation
-  postInstall = ''
-    [[ -f "$out/bin/hello-go" ]] || ln -s ./''${GOOS}_''${GOARCH}/hello-go $out/bin/hello-go
-  '';
-
   meta = {
     description = "Simple program printing hello world in Go";
     longDescription = ''
