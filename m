From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logseq: pin electron to electron_39 to fix plugin loading
Date: Sat, 16 May 2026 11:03:33 +0000
Message-ID: <520859.patch.358bd2f7e18e@nixpkgs.nixlore.dev>
In-Reply-To: <520859@nixpkgs.nixlore.dev>
References: <520859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520859/commits/358bd2f7e18e23fae8e3630afec67baa255a7507
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 45b3decff22b506cb166090db69ec9547302f1e8)
---
 pkgs/by-name/lo/logseq/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/logseq/package.nix b/pkgs/by-name/lo/logseq/package.nix
index 6c55dbaebded..2795a1da23ab 100644
--- a/pkgs/by-name/lo/logseq/package.nix
+++ b/pkgs/by-name/lo/logseq/package.nix
@@ -21,10 +21,13 @@
   xcbuild,
   zip,
 
-  electron,
+  electron_39,
   git,
 }:
 
+let
+  electron = electron_39;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "logseq";
   version = "0.10.15";
