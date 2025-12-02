From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coredns: fix cross
Date: Tue, 02 Dec 2025 16:59:35 +0000
Message-ID: <467203.patch.027c3c99a91c@nixpkgs.nixlore.dev>
In-Reply-To: <467203@nixpkgs.nixlore.dev>
References: <467203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467203/commits/027c3c99a91c4d54a216bd39ed1a291185a46f02
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, go generate attempts to pull in the C compiler
available in the environment. Setting CC to empty fixes the build when
cross-compiling, since running the intermediate executables `go
generate` creates would not work when using a C compiler build for the
wrong architecture.
---
 pkgs/by-name/co/coredns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
index fe8733125926..449c0ee660d8 100644
--- a/pkgs/by-name/co/coredns/package.nix
+++ b/pkgs/by-name/co/coredns/package.nix
@@ -76,7 +76,7 @@ buildGoModule (finalAttrs: {
     }
     diff -u plugin.cfg.orig plugin.cfg || true
     for src in ${toString (attrsToSources externalPlugins)}; do go get $src; done
-    GOOS= GOARCH= go generate
+    CC= GOOS= GOARCH= go generate
     go mod tidy
     go mod vendor
   '';
@@ -90,7 +90,7 @@ buildGoModule (finalAttrs: {
     chmod -R u+w vendor
     mv -t . vendor/go.{mod,sum} vendor/plugin.cfg
 
-    GOOS= GOARCH= go generate
+    CC= GOOS= GOARCH= go generate
   '';
 
   postPatch = ''
