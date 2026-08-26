From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tomlplusplus: fix build on musl
Date: Wed, 26 Aug 2026 23:42:09 +0000
Message-ID: <556859.patch.79a20d2d0ead@nixpkgs.nixlore.dev>
In-Reply-To: <556859@nixpkgs.nixlore.dev>
References: <556859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556859/commits/79a20d2d0ead13d23337abc790145189392c1cf6
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tomlplusplus/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/tomlplusplus/package.nix b/pkgs/by-name/to/tomlplusplus/package.nix
index 7d8286454fad..bd5d82a2a0cd 100644
--- a/pkgs/by-name/to/tomlplusplus/package.nix
+++ b/pkgs/by-name/to/tomlplusplus/package.nix
@@ -51,7 +51,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   # almost all tests fail on Darwin with the following exception:
   # libc++abi: terminating due to uncaught exception of type std::runtime_error: collate_byname<char>::collate_byname failed to construct for
-  doCheck = !stdenv.hostPlatform.isDarwin;
+  #
+  # 8/9 tests fail on musl as musl only provides C and C.UTF-8 locales
+  doCheck = !(stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isMusl);
 
   passthru = {
     updateScript = nix-update-script { };
