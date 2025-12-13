From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-prefetch-svn: add missing gnugrep input
Date: Sat, 13 Dec 2025 05:43:06 +0000
Message-ID: <470357.patch.9338b5aa3e78@nixpkgs.nixlore.dev>
In-Reply-To: <470357@nixpkgs.nixlore.dev>
References: <470357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470357/commits/9338b5aa3e78919906889d720eb8c3c4c10259f8
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/package-management/nix-prefetch-scripts/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
index 1dade613d9a5..8982dbc7539c 100644
--- a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
+++ b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
@@ -13,6 +13,7 @@
   gawk,
   gitMinimal,
   git-lfs,
+  gnugrep,
   gnused,
   jq,
   mercurial,
@@ -35,7 +36,7 @@ let
       installPhase = ''
         install -vD ${src} $out/bin/$name;
         wrapProgram $out/bin/$name \
-          --prefix PATH : ${lib.makeBinPath ( deps ++ [ coreutils ])} \
+          --prefix PATH : ${lib.makeBinPath (deps ++ [ coreutils ])} \
           --set HOME /homeless-shelter
       '';
 
@@ -75,6 +76,7 @@ rec {
     mercurial
   ];
   nix-prefetch-svn = mkPrefetchScript "svn" ../../../build-support/fetchsvn/nix-prefetch-svn [
+    gnugrep
     gnused
     subversion
   ];
