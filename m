From: "0xB10C" <b10c@b10c.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "bitcoin: Remove zlib transistive dependency from bitcoin"
Date: Mon, 20 Apr 2026 15:47:57 +0000
Message-ID: <511775.patch.193e6decd7a9@nixpkgs.nixlore.dev>
In-Reply-To: <511775@nixpkgs.nixlore.dev>
References: <511775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511775/commits/193e6decd7a92dcf3a880f7bb9fcde8d45e36202
X-GitHub-Login: 0xB10C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 57b26dec73a9f26c301322e4ceec0618a51994aa as it broke
the bitcoind build. See

- https://github.com/NixOS/nixpkgs/pull/474827#issuecomment-4287223019
- https://github.com/NixOS/nixpkgs/pull/511775#issuecomment-4287233678
---
 pkgs/top-level/all-packages.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3f70b152c560..ec5ec919fe8a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10898,9 +10898,6 @@ with pkgs;
 
   bitcoin = qt6Packages.callPackage ../applications/blockchains/bitcoin {
     withGui = true;
-    sqlite = sqlite.override {
-      zlib = null;
-    };
     zeromq = zeromq.override {
       enableCurve = false;
       enableDrafts = false;
