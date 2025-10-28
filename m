From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] thanos: Synchronize go build tags with upstream
Date: Tue, 28 Oct 2025 12:50:35 +0000
Message-ID: <456444.patch.ee5376fb58a5@nixpkgs.nixlore.dev>
In-Reply-To: <456444@nixpkgs.nixlore.dev>
References: <456444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456444/commits/ee5376fb58a5eec26f9810a5702907af1db47b58
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/thanos-io/thanos/issues/8543
---
 pkgs/by-name/th/thanos/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/th/thanos/package.nix b/pkgs/by-name/th/thanos/package.nix
index 46c795f15f53..48e32cec0779 100644
--- a/pkgs/by-name/th/thanos/package.nix
+++ b/pkgs/by-name/th/thanos/package.nix
@@ -24,6 +24,12 @@ buildGoModule rec {
 
   subPackages = "cmd/thanos";
 
+  # Verify in sync with https://github.com/thanos-io/thanos/blob/main/.promu.yml
+  tags = [
+    "netgo"
+    "slicelabels"
+  ];
+
   ldflags =
     let
       t = "github.com/prometheus/common/version";
