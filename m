From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wire-desktop: Disable auto updates
Date: Wed, 28 Jan 2026 11:16:10 +0000
Message-ID: <484697.patch.15e8f0588d82@nixpkgs.nixlore.dev>
In-Reply-To: <484697@nixpkgs.nixlore.dev>
References: <484697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484697/commits/15e8f0588d82316850a2eb2b8307fe43a8f2afe2
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wire-desktop/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/wi/wire-desktop/package.nix b/pkgs/by-name/wi/wire-desktop/package.nix
index 433ac876fbb2..3e98eef5298d 100644
--- a/pkgs/by-name/wi/wire-desktop/package.nix
+++ b/pkgs/by-name/wi/wire-desktop/package.nix
@@ -76,6 +76,9 @@ let
       ./update.sh
       ./.
     ];
+    # R-ryantm does not respect the commit feature, leading to inaccurate
+    # commit messages because it only sees the Linux version numbers.
+    # nixpkgs-update: no auto update
     supportedFeatures = [ "commit" ];
   };
 
