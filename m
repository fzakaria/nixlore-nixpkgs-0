From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bird-lg: set pname insted of name and move meta and version into the correct location
Date: Thu, 22 Jan 2026 06:43:42 +0000
Message-ID: <482557.patch.cc715984e0cf@nixpkgs.nixlore.dev>
In-Reply-To: <482557@nixpkgs.nixlore.dev>
References: <482557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482557/commits/cc715984e0cfe4814c280bc700ca319e0cf22972
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bird-lg/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bi/bird-lg/package.nix b/pkgs/by-name/bi/bird-lg/package.nix
index 3e65067056d9..1ad9d568af3c 100644
--- a/pkgs/by-name/bi/bird-lg/package.nix
+++ b/pkgs/by-name/bi/bird-lg/package.nix
@@ -50,12 +50,10 @@ let
   };
 in
 symlinkJoin {
-  name = "bird-lg-${bird-lg-frontend.version}";
+  pname = "bird-lg";
+  inherit (bird-lg-frontend) version meta;
   paths = [
     bird-lg-frontend
     bird-lg-proxy
   ];
 }
-// {
-  inherit (bird-lg-frontend) version meta;
-}
