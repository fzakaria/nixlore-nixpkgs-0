From: "sspans-sbp" <84081351+sspans-sbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] semantic-release: fix aarch64 by adding setuptools
Date: Wed, 15 Apr 2026 13:47:37 +0000
Message-ID: <510309.patch.6529dfa3c68d@nixpkgs.nixlore.dev>
In-Reply-To: <510309@nixpkgs.nixlore.dev>
References: <510309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510309/commits/6529dfa3c68d2396e586e789251cbf9e95bfbada
X-GitHub-Login: sspans-sbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/semantic-release/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/semantic-release/package.nix b/pkgs/by-name/se/semantic-release/package.nix
index 16d07edb37e3..d10c843d287e 100644
--- a/pkgs/by-name/se/semantic-release/package.nix
+++ b/pkgs/by-name/se/semantic-release/package.nix
@@ -24,12 +24,13 @@ buildNpmPackage rec {
 
   nativeBuildInputs = [
     python3
+    python3.pkgs.setuptools
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin cctools;
 
   # Fixes `semantic-release --version` output
   postPatch = ''
-    substituteInPlace package.json --replace \
+    substituteInPlace package.json --replace-fail \
       '"version": "0.0.0-development"' \
       '"version": "${version}"'
   '';
@@ -40,7 +41,5 @@ buildNpmPackage rec {
     homepage = "https://semantic-release.gitbook.io/semantic-release/";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.sestrella ];
-    # https://hydra.nixos.org/job/nixpkgs/trunk/semantic-release.aarch64-linux
-    badPlatforms = [ "aarch64-linux" ];
   };
 }
