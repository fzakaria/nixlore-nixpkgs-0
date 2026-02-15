From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bird3: move CPP into env for structuredAttrs
Date: Sun, 15 Feb 2026 22:34:34 +0000
Message-ID: <490850.patch.b267b1fc73ac@nixpkgs.nixlore.dev>
In-Reply-To: <490850@nixpkgs.nixlore.dev>
References: <490850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490850/commits/b267b1fc73acde8da94215f3554e7bd60f778baa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 415c07aae9640de0fb8b5961d4719250166e79a4)
---
 pkgs/by-name/bi/bird3/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bird3/package.nix b/pkgs/by-name/bi/bird3/package.nix
index 83b65e3ccc35..fda556fcd35e 100644
--- a/pkgs/by-name/bi/bird3/package.nix
+++ b/pkgs/by-name/bi/bird3/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     ./dont-create-sysconfdir-2.patch
   ];
 
-  CPP = "${stdenv.cc.targetPrefix}cpp -E";
+  env.CPP = "${stdenv.cc.targetPrefix}cpp -E";
 
   configureFlags = [
     "--localstatedir=/var"
