From: "0hlov3" <dev@schoenwald.aero>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omnictl: 1.10.6 -> 1.12.1
Date: Wed, 16 Sep 2026 08:14:05 +0000
Message-ID: <563811.patch.7b02964eb1cf@nixpkgs.nixlore.dev>
In-Reply-To: <563811@nixpkgs.nixlore.dev>
References: <563811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563811/commits/7b02964eb1cf71bd3c61fed40b9d6d7766c31437
X-GitHub-Login: 0hlov3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/siderolabs/omni/releases/tag/v1.12.1

Upstream now requires Go >=1.27.1, so switch to buildGo127Module.

Changelog: other
Signed-off-by: 0hlov3 <dev@schoenwald.aero>
---
 pkgs/by-name/om/omnictl/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/om/omnictl/package.nix b/pkgs/by-name/om/omnictl/package.nix
index a512ba947c8a..74ff6c597b43 100644
--- a/pkgs/by-name/om/omnictl/package.nix
+++ b/pkgs/by-name/om/omnictl/package.nix
@@ -1,23 +1,23 @@
 {
   lib,
   stdenv,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   installShellFiles,
 }:
 
-buildGoModule rec {
+buildGo127Module rec {
   pname = "omnictl";
-  version = "1.10.6";
+  version = "1.12.1";
 
   src = fetchFromGitHub {
     owner = "siderolabs";
     repo = "omni";
     rev = "v${version}";
-    hash = "sha256-3Fm7WM8ge7rz9h/UlvULrG8yzol8e/i+3FSvRBf/g+k=";
+    hash = "sha256-nERNdWZLCw/7o03MH7y+PpglA72Yf/llKvSJNQeLS1k=";
   };
 
-  vendorHash = "sha256-JZmRdWwZ2s5Ot+GopWg1jgCKruE+z6rltGch/DApuoI=";
+  vendorHash = "sha256-2bHYQdNMZPNpw7DzYBSHU044dx9cWU95Cwf5zev4Aqg=";
 
   ldflags = [
     "-s"
