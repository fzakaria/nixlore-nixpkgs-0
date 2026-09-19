From: "Louis Raymond" <louis.raymond2017@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omnictl: 1.10.6 -> 1.12.1
Date: Sat, 19 Sep 2026 18:05:42 +0000
Message-ID: <565003.patch.3a136bbb5eff@nixpkgs.nixlore.dev>
In-Reply-To: <565003@nixpkgs.nixlore.dev>
References: <565003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565003/commits/3a136bbb5effe4bd2156d512c32ac96b8388d457
X-GitHub-Login: GreatSymphonia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/siderolabs/omni/releases/tag/v1.12.1

Uses buildGo127Module since omni's go.mod now requires go >= 1.27.1
(the default `go` in nixpkgs is currently 1.26.7).

Assisted-by: Claude Code (claude-sonnet-5)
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
