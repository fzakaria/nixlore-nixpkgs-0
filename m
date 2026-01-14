From: =?utf-8?q?Ren=C3=A9_Neumann?= <necoro@necoro.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olaris-server: unbreak by bumping to latest HEAD
Date: Wed, 14 Jan 2026 23:37:28 +0000
Message-ID: <480201.patch.ce7777efee30@nixpkgs.nixlore.dev>
In-Reply-To: <480201@nixpkgs.nixlore.dev>
References: <480201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480201/commits/ce7777efee3056d4b53b0816163ad7f69139be8a
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/olaris-server/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ol/olaris-server/package.nix b/pkgs/by-name/ol/olaris-server/package.nix
index 22db2d5a5790..086889a3a52d 100644
--- a/pkgs/by-name/ol/olaris-server/package.nix
+++ b/pkgs/by-name/ol/olaris-server/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule rec {
   pname = "olaris-server";
-  version = "unstable-2022-06-11";
+  version = "unstable-2025-12-12";
 
   src = fetchFromGitLab {
     owner = "olaris";
     repo = "olaris-server";
-    rev = "bdb2aeb1595c941210249164a97c12404c1ae0d8";
-    hash = "sha256-Uhnh6GC85ORKnfHeYNtbSA40osuscxXDF5/kXJrF2Cs=";
+    rev = "d4b240e775225cb96ca1634f60faba8e4960ce67";
+    hash = "sha256-S3Qmoyha9ab/nRJbuPz2Rf8orZF43UFC+PFsPUcNoUY=";
   };
 
   preBuild =
@@ -39,7 +39,7 @@ buildGoModule rec {
     "-X gitlab.com/olaris/olaris-server/helpers.Version=${version}"
   ];
 
-  vendorHash = "sha256-bw8zvDGFBci9bELsxAD0otpNocBnO8aAcgyohLZ3Mv0=";
+  vendorHash = "sha256-z97hvJCq7ocWpoViq8+ZHtYp0AUGIEZxq0FPRnEYKSw=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -58,8 +58,6 @@ buildGoModule rec {
   '';
 
   meta = {
-    # Marked broken 2025-11-28 because it has failed on Hydra for at least one year.
-    broken = true;
     description = "Media manager and transcoding server";
     homepage = "https://gitlab.com/olaris/olaris-server";
     changelog = "https://gitlab.com/olaris/olaris-server/-/releases/v${version}";
