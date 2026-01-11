From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] daemontools: fix build with gcc 15
Date: Sun, 11 Jan 2026 14:53:12 +0000
Message-ID: <479045.patch.1143fc9b66bd@nixpkgs.nixlore.dev>
In-Reply-To: <479045@nixpkgs.nixlore.dev>
References: <479045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479045/commits/1143fc9b66bd13361e28f2fb3e5b106d80af01e2
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/daemontools/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/da/daemontools/package.nix b/pkgs/by-name/da/daemontools/package.nix
index ff4b1597c869..a2a8afbd00e5 100644
--- a/pkgs/by-name/da/daemontools/package.nix
+++ b/pkgs/by-name/da/daemontools/package.nix
@@ -30,6 +30,10 @@ stdenv.mkDerivation rec {
     ./fix-nix-usernamespace-build.patch
   ];
 
+  # opt out of GCC 15's stricter C standards
+  # https://github.com/NixOS/nixpkgs/issues/475479
+  env.NIX_CFLAGS_COMPILE = toString [ "-std=gnu17" ];
+
   outputs = [
     "out"
     "man"
