From: "Willy" <jemand771@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vencord: 1.15.13 -> 1.15.16
Date: Fri, 06 Nov 2026 21:45:53 +0000
Message-ID: <584169.patch.19375cd0259c@nixpkgs.nixlore.dev>
In-Reply-To: <584169@nixpkgs.nixlore.dev>
References: <584169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584169/commits/19375cd0259c026cbe65f239d885b41babc2e801
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Vendicated/Vencord/compare/v1.15.13...v1.15.16
---
 pkgs/by-name/ve/vencord/package.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
index d686182a7eae..5f1c88080897 100644
--- a/pkgs/by-name/ve/vencord/package.nix
+++ b/pkgs/by-name/ve/vencord/package.nix
@@ -22,32 +22,23 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vencord";
-  version = "1.15.13";
+  version = "1.15.16";
 
   src = fetchFromGitHub {
     owner = "Vendicated";
     repo = "Vencord";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YuzFkZafNJ0brt2S3gg+pm6xYXZEAjBkDH76cb0dmd8=";
+    hash = "sha256-aUJubLJpyLAZWiOezqFxPY6oVPgWVPQpajFqrJvrO9U=";
   };
 
-  patches = [ ./fix-deps.patch ];
-
-  postPatch = ''
-    substituteInPlace packages/vencord-types/package.json \
-      --replace-fail '"@types/react": "18.3.1"' '"@types/react": "19.1.0"'
-  '';
-
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs)
       pname
       src
-      patches
-      postPatch
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-4dZTLwLoWnz6/svC6HH6SFuroYmPWDEpEAtByGzGHEw=";
+    hash = "sha256-HS8uZNepvDefjrsG3buVLFCVv7sHvazcwdpcT3EQ/78=";
   };
 
   nativeBuildInputs = [
