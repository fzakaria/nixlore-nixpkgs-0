From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-desktop: convert commandLineArgs usage from warning to throw
Date: Sun, 04 Oct 2026 17:48:44 +0000
Message-ID: <570229.patch.f6ba1eb50cba@nixpkgs.nixlore.dev>
In-Reply-To: <570229@nixpkgs.nixlore.dev>
References: <570229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570229/commits/f6ba1eb50cba57792ceb32aef4c96418ecdfdeeb
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option will be deleted once 26.05 will reach EOF. This should not
be backported to stable.

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/si/signal-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index 8d34feb31297..1077d3211243 100644
--- a/pkgs/by-name/si/signal-desktop/package.nix
+++ b/pkgs/by-name/si/signal-desktop/package.nix
@@ -28,8 +28,8 @@
 
   withAppleEmojis ? false,
 }:
-assert lib.warnIf (commandLineArgs != "")
-  "`commandLineArgs` has been deprecated and will be removed in the future. Consider creating a wrapper script or a desktop entry with your desired flags."
+assert lib.throwIf (commandLineArgs != "")
+  "`commandLineArgs` has been removed. Consider creating a wrapper script or a desktop entry with your desired flags."
   true;
 let
   nodejs = nodejs_24;
