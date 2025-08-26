From: "Matthias Thym" <git@thym.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-slim: fix wrapping
Date: Tue, 26 Aug 2025 13:37:50 +0000
Message-ID: <437114.patch.94957a51ae27@nixpkgs.nixlore.dev>
In-Reply-To: <437114@nixpkgs.nixlore.dev>
References: <437114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437114/commits/94957a51ae27ed8e8e8c35663b8362cd5a392b42
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docker-slim/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/docker-slim/package.nix b/pkgs/by-name/do/docker-slim/package.nix
index e2102287523d..8b6cd78b0784 100644
--- a/pkgs/by-name/do/docker-slim/package.nix
+++ b/pkgs/by-name/do/docker-slim/package.nix
@@ -2,7 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  makeBinaryWrapper,
+  makeShellWrapper,
 }:
 
 buildGoModule rec {
@@ -25,7 +25,7 @@ buildGoModule rec {
     "cmd/slim-sensor"
   ];
 
-  nativeBuildInputs = [ makeBinaryWrapper ];
+  nativeBuildInputs = [ makeShellWrapper ];
 
   preBuild = ''
     go generate ./...
