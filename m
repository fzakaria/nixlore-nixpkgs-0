From: "Manuel Mendez" <git@i.m.mmlb.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] commitmsgfmt: add updateScript
Date: Wed, 15 Oct 2025 02:04:58 +0000
Message-ID: <452133.patch.c37dec0c7955@nixpkgs.nixlore.dev>
In-Reply-To: <452133@nixpkgs.nixlore.dev>
References: <452133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452133/commits/c37dec0c7955c2d9a1e1631e82119f1b611359c9
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commitmsgfmt/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/commitmsgfmt/package.nix b/pkgs/by-name/co/commitmsgfmt/package.nix
index af194a5822d3..7620aead735e 100644
--- a/pkgs/by-name/co/commitmsgfmt/package.nix
+++ b/pkgs/by-name/co/commitmsgfmt/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitLab,
   testers,
   commitmsgfmt,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "commitmsgfmt";
@@ -22,6 +23,7 @@ rustPlatform.buildRustPackage rec {
     package = commitmsgfmt;
     command = "commitmsgfmt -V";
   };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     homepage = "https://gitlab.com/mkjeldsen/commitmsgfmt";
