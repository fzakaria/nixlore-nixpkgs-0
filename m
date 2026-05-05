From: "Christoph Jabs" <christoph.jabs@helsinki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nuweb: fix build by setting C17
Date: Tue, 05 May 2026 08:59:00 +0000
Message-ID: <516791.patch.b14a98dc71d6@nixpkgs.nixlore.dev>
In-Reply-To: <516791@nixpkgs.nixlore.dev>
References: <516791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516791/commits/b14a98dc71d6c972c404af92f03e8db10940cc3d
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nuweb/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nu/nuweb/package.nix b/pkgs/by-name/nu/nuweb/package.nix
index f3ee25d8fa81..99778179f95e 100644
--- a/pkgs/by-name/nu/nuweb/package.nix
+++ b/pkgs/by-name/nu/nuweb/package.nix
@@ -25,7 +25,10 @@ stdenv.mkDerivation rec {
   # gcc-10. Otherwise build fails as:
   #   ld: global.o:/build/nuweb-1.62/global.h:91: multiple definition of
   #     `current_sector'; main.o:/build/nuweb-1.62/global.h:91: first defined here
-  env.NIX_CFLAGS_COMPILE = "-fcommon";
+  # GCC 15 uses C23, which fails with the following error
+  # main.c:4:5: warning: old-style function definition [-Wold-style-definition]
+  #     4 | int main(argc, argv)
+  env.NIX_CFLAGS_COMPILE = "-fcommon -std=gnu17";
 
   buildPhase = ''
     make nuweb
