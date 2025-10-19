From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lightning-loop: set CGO_ENABLED=0
Date: Sun, 19 Oct 2025 22:58:41 +0000
Message-ID: <453641.patch.d956eef3fde8@nixpkgs.nixlore.dev>
In-Reply-To: <453641@nixpkgs.nixlore.dev>
References: <453641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453641/commits/d956eef3fde8f9dcf9cee21527353d38ea272528
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sync it with how upstream is built for release:
https://github.com/lightninglabs/loop/blob/v0.31.4-beta/release.sh#L270
---
 pkgs/by-name/li/lightning-loop/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/lightning-loop/package.nix b/pkgs/by-name/li/lightning-loop/package.nix
index 0930b8025f1d..8db5d3ba5dfd 100644
--- a/pkgs/by-name/li/lightning-loop/package.nix
+++ b/pkgs/by-name/li/lightning-loop/package.nix
@@ -23,6 +23,8 @@ buildGoModule rec {
     "cmd/loopd"
   ];
 
+  env.CGO_ENABLED = 0;
+
   nativeBuildInputs = [ installShellFiles ];
 
   ldflags = [
