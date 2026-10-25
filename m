From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-cover-treemap: exclude web UI
Date: Sun, 25 Oct 2026 14:58:55 +0000
Message-ID: <578836.patch.7615b8def8b2@nixpkgs.nixlore.dev>
In-Reply-To: <578836@nixpkgs.nixlore.dev>
References: <578836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578836/commits/7615b8def8b201496fed344beb7509269d0fcac5
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_015HBu8nx6hF1s4JaR6hhLHk
---
 pkgs/by-name/go/go-cover-treemap/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/go/go-cover-treemap/package.nix b/pkgs/by-name/go/go-cover-treemap/package.nix
index 0ecd931de750..f540027036a0 100644
--- a/pkgs/by-name/go/go-cover-treemap/package.nix
+++ b/pkgs/by-name/go/go-cover-treemap/package.nix
@@ -17,6 +17,9 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-JWeCwsPFbQWI60i60GFSQcy7MJ0nDraRb0xf1t4H8RY=";
 
+  # The web UI is for `GOOS=js` only.
+  excludedPackages = [ "web" ];
+
   ldflags = [
     "-s"
     "-w"
