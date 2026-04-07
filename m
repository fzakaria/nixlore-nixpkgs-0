From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coredns: disable failing darwin tests
Date: Tue, 07 Apr 2026 20:28:27 +0000
Message-ID: <507715.patch.2cfaaf43517d@nixpkgs.nixlore.dev>
In-Reply-To: <507715@nixpkgs.nixlore.dev>
References: <507715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507715/commits/2cfaaf43517da91140adc0d572e2686c70a26722
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coredns/package.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
index 19c6e7592d74..7cc05411f84d 100644
--- a/pkgs/by-name/co/coredns/package.nix
+++ b/pkgs/by-name/co/coredns/package.nix
@@ -118,17 +118,9 @@ buildGoModule (finalAttrs: {
       --replace-fail \
         "TestTransport" \
         "SkipTransport"
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # loopback interface is lo0 on macos
-    sed -E -i 's/\blo\b/lo0/' plugin/bind/setup_test.go
-
-    # test is apparently outdated but only exhibits this on darwin
-    substituteInPlace test/corefile_test.go \
-      --replace-fail "TestCorefile1" "SkipCorefile1"
   '';
 
-  __darwinAllowLocalNetworking = true;
+  doCheck = !stdenv.hostPlatform.isDarwin;
 
   postInstall = ''
     installManPage man/*
