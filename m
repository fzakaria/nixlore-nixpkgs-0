From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.gitlab.runner: block unstable only on x86_64-linux
Date: Thu, 25 Dec 2025 08:12:17 +0000
Message-ID: <474031.patch.9f537735e7ca@nixpkgs.nixlore.dev>
In-Reply-To: <474031@nixpkgs.nixlore.dev>
References: <474031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474031/commits/9f537735e7caecbc559fcf4d4d0e6b7ab100e53f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux test doesn't seem to work here (and it's new):
https://hydra.nixos.org/build/317058545#tabs-buildsteps
---
 nixos/release-combined.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 6730a9faa4d8..6df53cfe509e 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -99,7 +99,7 @@ rec {
         (onFullSupported "nixos.tests.firewall")
         (onFullSupported "nixos.tests.fontconfig-default-fonts")
         (onFullSupported "nixos.tests.gitlab.gitlab")
-        (onFullSupported "nixos.tests.gitlab.runner")
+        (onSystems [ "x86_64-linux" ] "nixos.tests.gitlab.runner")
         (onFullSupported "nixos.tests.gnome")
         (onSystems [ "x86_64-linux" ] "nixos.tests.hibernate")
         (onFullSupported "nixos.tests.i3wm")
