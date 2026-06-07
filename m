From: "Palmer Cox" <p@lmercox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coredns: Fix on Darwin
Date: Sun, 07 Jun 2026 00:34:34 +0000
Message-ID: <528984.patch.5c4108db616f@nixpkgs.nixlore.dev>
In-Reply-To: <528984@nixpkgs.nixlore.dev>
References: <528984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528984/commits/5c4108db616f7ad5d701fe1513628a2ffda8fa66
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The removed replacement no longer worked and was causing the build
failure. The package builds fine without it.
---
 pkgs/by-name/co/coredns/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
index 189ab608471b..c46b4a1bd19d 100644
--- a/pkgs/by-name/co/coredns/package.nix
+++ b/pkgs/by-name/co/coredns/package.nix
@@ -123,10 +123,6 @@ buildGoModule (finalAttrs: {
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     # loopback interface is lo0 on macos
     sed -E -i 's/\blo\b/lo0/' plugin/bind/setup_test.go
-
-    # test is apparently outdated but only exhibits this on darwin
-    substituteInPlace test/corefile_test.go \
-      --replace-fail "TestCorefile1" "SkipCorefile1"
   '';
 
   __darwinAllowLocalNetworking = true;
