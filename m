From: "gumball76" <246793920+gumball76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] zeroad{-unwrapped,-data}: fetch source via https
Date: Sun, 16 Nov 2025 19:53:35 +0000
Message-ID: <462340.patch.46df0ee9d80a@nixpkgs.nixlore.dev>
In-Reply-To: <462340@nixpkgs.nixlore.dev>
References: <462340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462340/commits/46df0ee9d80afea2e9b56d6dcdcf8a6a46805e9a
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no reason to leave http as the default. Https is far more
secure.
---
 pkgs/by-name/ze/zeroad-data/package.nix      | 2 +-
 pkgs/by-name/ze/zeroad-unwrapped/package.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ze/zeroad-data/package.nix b/pkgs/by-name/ze/zeroad-data/package.nix
index 74eea77ad053..94b05b820e28 100644
--- a/pkgs/by-name/ze/zeroad-data/package.nix
+++ b/pkgs/by-name/ze/zeroad-data/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
   inherit (zeroad-unwrapped) version;
 
   src = fetchurl {
-    url = "http://releases.wildfiregames.com/0ad-${version}-unix-data.tar.xz";
+    url = "https://releases.wildfiregames.com/0ad-${version}-unix-data.tar.xz";
     hash = "sha256-g34tbd8TiwJfwCAXJF11gaS7hP2UtCwOYF0yG3AXqZg=";
   };
 
diff --git a/pkgs/by-name/ze/zeroad-unwrapped/package.nix b/pkgs/by-name/ze/zeroad-unwrapped/package.nix
index 3adaf5427cd5..d1e231957db7 100644
--- a/pkgs/by-name/ze/zeroad-unwrapped/package.nix
+++ b/pkgs/by-name/ze/zeroad-unwrapped/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
   version = "0.27.1";
 
   src = fetchurl {
-    url = "http://releases.wildfiregames.com/0ad-${version}-unix-build.tar.xz";
+    url = "https://releases.wildfiregames.com/0ad-${version}-unix-build.tar.xz";
     hash = "sha256-oKU1XutZaNJPKDdwc2FQ2XTa/sugd1TUZicH3BcBa/s=";
   };
 
