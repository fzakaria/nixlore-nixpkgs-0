From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adalanche: exclude Windows-only packages
Date: Sun, 25 Oct 2026 14:58:52 +0000
Message-ID: <578835.patch.80c654b0292d@nixpkgs.nixlore.dev>
In-Reply-To: <578835@nixpkgs.nixlore.dev>
References: <578835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578835/commits/80c654b0292d048af842293cf4290a7a39c82e94
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_015HBu8nx6hF1s4JaR6hhLHk
---
 pkgs/by-name/ad/adalanche/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ad/adalanche/package.nix b/pkgs/by-name/ad/adalanche/package.nix
index 9631f28a6b18..9668bf657fae 100644
--- a/pkgs/by-name/ad/adalanche/package.nix
+++ b/pkgs/by-name/ad/adalanche/package.nix
@@ -18,6 +18,12 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-3HulDSR6rWyxvImWBH1m5nfUwnUDQO9ALfyT2D8xmJc=";
 
+  # The collectors are for Windows only.
+  excludedPackages = [
+    "collector"
+    "localmachine/collect"
+  ];
+
   buildInputs = [
     libpcap
   ];
