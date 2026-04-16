From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openthread-border-router: fix pname, use install for otbr-firewall
Date: Thu, 16 Apr 2026 04:54:32 +0000
Message-ID: <510480.patch.08dbb55b1686@nixpkgs.nixlore.dev>
In-Reply-To: <510480@nixpkgs.nixlore.dev>
References: <510480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510480/commits/08dbb55b16867b350cfdc795f901b8db041be1b0
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openthread-border-router/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
index d9b1d429492d..b1c8bc935e02 100644
--- a/pkgs/by-name/op/openthread-border-router/package.nix
+++ b/pkgs/by-name/op/openthread-border-router/package.nix
@@ -17,7 +17,7 @@
   buildNpmPackage,
 }:
 let
-  pname = "ot-br-posix";
+  pname = "openthread-border-router";
   version = "0-unstable-2025-06-12";
 
   src = fetchFromGitHub {
@@ -74,9 +74,7 @@ stdenv.mkDerivation {
   ];
 
   postInstall = ''
-    mkdir -p $out/bin
-    cp ../script/otbr-firewall $out/bin/
-    chmod +x $out/bin/otbr-firewall
+    install -Dm555 -t $out/bin ../script/otbr-firewall
   '';
 
   cmakeFlags = [
