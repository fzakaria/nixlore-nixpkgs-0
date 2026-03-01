From: "Benjamin Tan" <benjamin@dev.ofcr.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-pkgs: 0.11.0 -> 0.15.0
Date: Sun, 01 Mar 2026 11:34:53 +0000
Message-ID: <495496.patch.55c2df36f2b5@nixpkgs.nixlore.dev>
In-Reply-To: <495496@nixpkgs.nixlore.dev>
References: <495496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495496/commits/55c2df36f2b5aacb5550e2c638f6295f3e476607
X-GitHub-Login: bnjmnt4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-pkgs/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gi/git-pkgs/package.nix b/pkgs/by-name/gi/git-pkgs/package.nix
index 5b67fe053d4c..f9129e58a864 100644
--- a/pkgs/by-name/gi/git-pkgs/package.nix
+++ b/pkgs/by-name/gi/git-pkgs/package.nix
@@ -7,16 +7,16 @@
 }:
 buildGoModule rec {
   pname = "git-pkgs";
-  version = "0.11.0";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "git-pkgs";
     repo = "git-pkgs";
     tag = "v${version}";
-    hash = "sha256-XjW3qwybTmzW2CNgu1Edgs5ZZ9xl3+uS4sT8VWD3jyQ=";
+    hash = "sha256-ePkLzUlHgFTJjzcZ5SP1LNcSCnaUhTO2nxDpt/jjvBc=";
   };
 
-  vendorHash = "sha256-/LJwq17f7SAjSV2ZcLrdaKZYf9RVJ9wtYqEsW0ubT1Q=";
+  vendorHash = "sha256-3753+h7NBpawkk0+UL+chIvS7vfklDU+T8uKjHsD6Yc=";
 
   subPackages = [ "." ];
 
@@ -24,13 +24,10 @@ buildGoModule rec {
     "-X github.com/git-pkgs/git-pkgs/cmd.version=${version}"
   ];
 
-  # Tries to access the internet.
-  doCheck = false;
-
   nativeBuildInputs = [ installShellFiles ];
 
   postBuild = ''
-    go run scripts/generate-man.go
+    go run scripts/generate-man/main.go
     installManPage man/*.1
   '';
 
