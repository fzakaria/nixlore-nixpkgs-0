From: "Austin Butler" <austin@butler.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpulimit: fix build with GCC 15
Date: Fri, 02 Jan 2026 06:43:53 +0000
Message-ID: <476144.patch.c55abf3e442f@nixpkgs.nixlore.dev>
In-Reply-To: <476144@nixpkgs.nixlore.dev>
References: <476144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476144/commits/c55abf3e442f3f636d3174ff398b8c5d4e5324a6
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpulimit/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cp/cpulimit/package.nix b/pkgs/by-name/cp/cpulimit/package.nix
index 14a9d4d28b05..49ecd04353f5 100644
--- a/pkgs/by-name/cp/cpulimit/package.nix
+++ b/pkgs/by-name/cp/cpulimit/package.nix
@@ -15,6 +15,8 @@ stdenv.mkDerivation rec {
     sha256 = "1dz045yhcsw1rdamzpz4bk8mw888in7fyqk1q1b3m1yk4pd1ahkh";
   };
 
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   patches = [
     ./remove-sys-sysctl.h.patch
     ./get-missing-basename.patch
