From: "Xela" <git@xela.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.plasma-workspace-wallpapers: support all platforms
Date: Wed, 24 Jun 2026 04:47:34 +0000
Message-ID: <534813.patch.e7420d4ab5b3@nixpkgs.nixlore.dev>
In-Reply-To: <534813@nixpkgs.nixlore.dev>
References: <534813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534813/commits/e7420d4ab5b30c2b5d01f45b798ba920b4442ffe
X-GitHub-Login: xela-zone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/plasma-workspace-wallpapers/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/plasma/plasma-workspace-wallpapers/default.nix b/pkgs/kde/plasma/plasma-workspace-wallpapers/default.nix
index 5d661c1c94fd..3a9553c7315e 100644
--- a/pkgs/kde/plasma/plasma-workspace-wallpapers/default.nix
+++ b/pkgs/kde/plasma/plasma-workspace-wallpapers/default.nix
@@ -1,9 +1,11 @@
 {
+  lib,
   mkKdeDerivation,
   extra-cmake-modules,
 }:
 mkKdeDerivation {
   pname = "plasma-workspace-wallpapers";
-
   extraBuildInputs = [ extra-cmake-modules ];
+
+  meta.platforms = lib.platforms.all;
 }
