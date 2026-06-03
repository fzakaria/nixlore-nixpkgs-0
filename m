From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gpclient: disable automatic update
Date: Wed, 03 Jun 2026 23:59:25 +0000
Message-ID: <527790.patch.344a3c2437fe@nixpkgs.nixlore.dev>
In-Reply-To: <527790@nixpkgs.nixlore.dev>
References: <527790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527790/commits/344a3c2437fe3b60e063e8571c370808375a14a4
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpclient/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gp/gpclient/package.nix b/pkgs/by-name/gp/gpclient/package.nix
index bdd6c40375ac..c29407821041 100644
--- a/pkgs/by-name/gp/gpclient/package.nix
+++ b/pkgs/by-name/gp/gpclient/package.nix
@@ -26,6 +26,9 @@
 rustPlatform.buildRustPackage {
   pname = "gpclient";
 
+  # Keep automatic updates anchored on gpauth so the bot updates both
+  # package outputs in one PR.
+  # nixpkgs-update: no auto update
   inherit (gpauth)
     cargoHash
     meta
