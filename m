From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-slim: build the sensor on Linux only
Date: Sun, 25 Oct 2026 14:58:49 +0000
Message-ID: <578834.patch.14204def370b@nixpkgs.nixlore.dev>
In-Reply-To: <578834@nixpkgs.nixlore.dev>
References: <578834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578834/commits/14204def370be9547f82beae65274c5021d66394
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_015HBu8nx6hF1s4JaR6hhLHk
---
 pkgs/by-name/do/docker-slim/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/do/docker-slim/package.nix b/pkgs/by-name/do/docker-slim/package.nix
index d5c7e491ea67..0546b2ba25db 100644
--- a/pkgs/by-name/do/docker-slim/package.nix
+++ b/pkgs/by-name/do/docker-slim/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
   makeBinaryWrapper,
@@ -22,6 +23,9 @@ buildGoModule (finalAttrs: {
 
   subPackages = [
     "cmd/slim"
+  ]
+  # The sensor runs in Linux containers.
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     "cmd/slim-sensor"
   ];
 
