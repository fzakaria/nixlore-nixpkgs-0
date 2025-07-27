From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] tailscale: disable packet_filter_test
Date: Sun, 27 Jul 2025 13:34:11 +0000
Message-ID: <428837.patch.2cd1c3afa160@nixpkgs.nixlore.dev>
In-Reply-To: <428837@nixpkgs.nixlore.dev>
References: <428837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428837/commits/2cd1c3afa1600eab993b29bc87952ab98807d5e6
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a296d255d98fcac8de4353027b84f3b6ba09650e)
---
 pkgs/by-name/ta/tailscale/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 77b87dd527f4..aed8172b5a1f 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -98,6 +98,10 @@ buildGoModule {
 
     # several tests hang
     rm tsnet/tsnet_test.go
+
+    # new test, probably missing import
+    # reported: https://github.com/tailscale/tailscale/issues/16051
+    rm tsnet/packet_filter_test.go
   '';
 
   checkFlags =
