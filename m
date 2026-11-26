From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl.buildEnv: expand paths on bash side
Date: Thu, 26 Nov 2026 22:15:52 +0000
Message-ID: <593883.patch.4b568d41a61f@nixpkgs.nixlore.dev>
In-Reply-To: <593883@nixpkgs.nixlore.dev>
References: <593883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593883/commits/4b568d41a61fb980ad29b5c57e713aaf18c0eb1d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildEnv enables structuredAttrs, so we can safely treat paths as an array.
---
 pkgs/development/interpreters/perl/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/perl/wrapper.nix b/pkgs/development/interpreters/perl/wrapper.nix
index 06144c8cc5ea..73be99286444 100644
--- a/pkgs/development/interpreters/perl/wrapper.nix
+++ b/pkgs/development/interpreters/perl/wrapper.nix
@@ -38,7 +38,7 @@ let
         mkdir -p "$out/bin"
 
         # take every binary from perl packages and put them into the env
-        for path in ${lib.concatStringsSep " " paths}; do
+        for path in "''${paths[@]}"; do
           if [ -d "$path/bin" ]; then
             cd "$path/bin"
             for prg in *; do
