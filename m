From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] tio: fix Bash completion
Date: Tue, 23 Sep 2025 04:08:02 +0000
Message-ID: <445404.patch.17a44de02511@nixpkgs.nixlore.dev>
In-Reply-To: <445404@nixpkgs.nixlore.dev>
References: <445404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445404/commits/17a44de0251157ef4682e5bd00f6d020ae83de15
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bash-completion` is a runtime dependency, so it needs to be in buildInputs,
not nativeBuildInputs.

(cherry picked from commit 7afd638334b1a8dd9e16d9404abf63e30fe32a8b)
---
 pkgs/by-name/ti/tio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/tio/package.nix b/pkgs/by-name/ti/tio/package.nix
index b0c19c703665..f37ffdfb3248 100644
--- a/pkgs/by-name/ti/tio/package.nix
+++ b/pkgs/by-name/ti/tio/package.nix
@@ -29,13 +29,13 @@ stdenv.mkDerivation (finalAttrs: {
     inih
     lua
     glib
+    bash-completion
   ] ++ lib.optionals (stdenv.hostPlatform.isDarwin) [ darwin.apple_sdk.frameworks.IOKit ];
 
   nativeBuildInputs = [
     meson
     ninja
     pkg-config
-    bash-completion
   ];
 
   meta = with lib; {
