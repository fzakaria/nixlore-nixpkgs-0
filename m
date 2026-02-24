From: "John Chadwick" <john@jchw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wlroots_0_20: init at 0.20.0-rc3
Date: Tue, 24 Feb 2026 02:00:15 +0000
Message-ID: <493519.patch.0932aaf5248e@nixpkgs.nixlore.dev>
In-Reply-To: <493519@nixpkgs.nixlore.dev>
References: <493519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493519/commits/0932aaf5248e18d23fd9c4c464b2704ff0174cd4
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wlroots/default.nix | 8 ++++++++
 pkgs/top-level/all-packages.nix                | 1 +
 2 files changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
index 81c506366c9e..1bd5d05cca2c 100644
--- a/pkgs/development/libraries/wlroots/default.nix
+++ b/pkgs/development/libraries/wlroots/default.nix
@@ -172,4 +172,12 @@ in
     version = "0.19.3";
     hash = "sha256-J+wSVUtuizaCyCn523chFbE8VtbPjyu5XYv5eLT+GM0=";
   };
+
+  wlroots_0_20 = generic {
+    version = "0.20.0-rc3";
+    hash = "sha256-qUhb/hDw4v28wwB/TTKIN0TJvuBCayXBKFbXMzGd7Cs=";
+    extraBuildInputs = [
+      lcms2
+    ];
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f1c2f437c098..4fc903482894 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9722,6 +9722,7 @@ with pkgs;
   inherit (callPackages ../development/libraries/wlroots { })
     wlroots_0_18
     wlroots_0_19
+    wlroots_0_20
     ;
 
   sway-contrib = recurseIntoAttrs (callPackages ../applications/misc/sway-contrib { });
