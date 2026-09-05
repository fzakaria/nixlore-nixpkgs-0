From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go: drop GO111MODULE
Date: Sat, 05 Sep 2026 16:10:41 +0000
Message-ID: <560250.patch.9a1444ff8a46@nixpkgs.nixlore.dev>
In-Reply-To: <560250@nixpkgs.nixlore.dev>
References: <560250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560250/commits/9a1444ff8a464364c34a2870e5fda1bbe9f6bc11
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This defaults to on since go 1.16, see https://go.dev/ref/mod#mod-commands
---
 pkgs/build-support/go/module.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index b9722cc413a6..a11cd872c596 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -219,7 +219,6 @@ lib.extendMkDerivation {
       env = args.env or { } // {
         inherit (go) GOOS GOARCH;
 
-        GO111MODULE = "on";
         GOTOOLCHAIN = "local";
 
         CGO_ENABLED = args.env.CGO_ENABLED or go.CGO_ENABLED;
