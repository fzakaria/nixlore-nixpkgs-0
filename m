From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] nixosTests.nginx.*.etag-compression: make container test
Date: Mon, 19 Oct 2026 11:25:32 +0000
Message-ID: <575962.patch.93b3e3ae990d@nixpkgs.nixlore.dev>
In-Reply-To: <575962@nixpkgs.nixlore.dev>
References: <575962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575962/commits/93b3e3ae990dbb45d71cfa78efbca083929937b7
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test verifies part of our etag patch, so not having a full-blown VM
with all the hardening tested is fine here.
---
 nixos/tests/nginx/etag-compression.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/nginx/etag-compression.nix b/nixos/tests/nginx/etag-compression.nix
index 218c754eecfd..2cf7cbf217ea 100644
--- a/nixos/tests/nginx/etag-compression.nix
+++ b/nixos/tests/nginx/etag-compression.nix
@@ -6,7 +6,7 @@
 {
   name = "nginx-etag-compression-${name}";
 
-  nodes.machine =
+  containers.machine =
     { pkgs, lib, ... }:
     {
       services.nginx = {
