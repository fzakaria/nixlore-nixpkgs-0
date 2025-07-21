From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pack: switch to `finalAttrs` pattern
Date: Mon, 21 Jul 2025 16:45:32 +0000
Message-ID: <427193.patch.024c463afac2@nixpkgs.nixlore.dev>
In-Reply-To: <427193@nixpkgs.nixlore.dev>
References: <427193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427193/commits/024c463afac24a7ccccc61d3e4696775c3821d45
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pack/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pa/pack/package.nix b/pkgs/by-name/pa/pack/package.nix
index 9324880d9555..8aba6bdefce1 100644
--- a/pkgs/by-name/pa/pack/package.nix
+++ b/pkgs/by-name/pa/pack/package.nix
@@ -7,14 +7,14 @@
   pack,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "pack";
   version = "0.37.0";
 
   src = fetchFromGitHub {
     owner = "buildpacks";
     repo = "pack";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-QCN0UvWa5u9XX5LvY3yD8Xz2s1XzZUg/WXnAfWwZnY0=";
   };
 
@@ -25,7 +25,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/buildpacks/pack.Version=${version}"
+    "-X github.com/buildpacks/pack.Version=${finalAttrs.version}"
   ];
 
   passthru = {
@@ -40,4 +40,4 @@ buildGoModule rec {
     mainProgram = "pack";
     maintainers = with lib.maintainers; [ drupol ];
   };
-}
+})
