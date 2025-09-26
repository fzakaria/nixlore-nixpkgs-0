From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] backrest: fix tests on Darwin
Date: Fri, 26 Sep 2025 03:03:33 +0000
Message-ID: <446218.patch.fcde7803d9da@nixpkgs.nixlore.dev>
In-Reply-To: <446218@nixpkgs.nixlore.dev>
References: <446218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446218/commits/fcde7803d9daad6ff9023a0e22cfe4f1d9e8bc89
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/backrest/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ba/backrest/package.nix b/pkgs/by-name/ba/backrest/package.nix
index 98741ded90e4..56315431180a 100644
--- a/pkgs/by-name/ba/backrest/package.nix
+++ b/pkgs/by-name/ba/backrest/package.nix
@@ -2,7 +2,9 @@
   buildGoModule,
   fetchFromGitHub,
   gzip,
+  iana-etc,
   lib,
+  libredirect,
   nodejs,
   pnpm_9,
   restic,
@@ -76,7 +78,10 @@ buildGoModule {
     go generate -skip="npm" ./...
   '';
 
-  nativeCheckInputs = [ util-linux ];
+  nativeCheckInputs = [
+    util-linux
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ libredirect.hook ];
 
   checkFlags =
     let
@@ -96,11 +101,12 @@ buildGoModule {
     # Use restic from nixpkgs, otherwise download fails in sandbox
     export BACKREST_RESTIC_COMMAND="${restic}/bin/restic"
     export HOME=$(pwd)
+  ''
+  + lib.optionalString (stdenv.hostPlatform.isDarwin) ''
+    export NIX_REDIRECTS=/etc/protocols=${iana-etc}/etc/protocols:/etc/services=${iana-etc}/etc/services
   '';
 
-  # skip tests on darwin due to /etc/protocols failure
-  # `__darwinAllowLocalNetworking = true;` wasn't sufficient
-  doCheck = !stdenv.isDarwin;
+  doCheck = true;
 
   postInstall = ''
     wrapProgram $out/bin/backrest \
