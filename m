From: "mikaeladev" <mikaeladev@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openlinkhub: install binary to `$out/opt/OpenLinkHub`
Date: Mon, 29 Jun 2026 01:52:55 +0000
Message-ID: <536506.patch.6511f4999a8e@nixpkgs.nixlore.dev>
In-Reply-To: <536506@nixpkgs.nixlore.dev>
References: <536506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536506/commits/6511f4999a8ebd9659c0bb3b002c82a377fc91b1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

makes openlinkhub work out of the box, provided that `$out/opt/OpenLinkHub` is
copied to a mutable directory and run from there.

(cherry picked from commit dcc4fcf8aeae1f77d81e63241e0d753c2dffc8cd)
---
 pkgs/by-name/op/openlinkhub/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openlinkhub/package.nix b/pkgs/by-name/op/openlinkhub/package.nix
index 7d15eadd40a4..067c2d28ddfc 100644
--- a/pkgs/by-name/op/openlinkhub/package.nix
+++ b/pkgs/by-name/op/openlinkhub/package.nix
@@ -37,10 +37,12 @@ buildGoModule (finalAttrs: {
     runHook preInstall
 
     install -Dm 644 -t $out/etc/udev/rules.d 99-openlinkhub.rules
-    install -Dm 755 -t $out/bin $GOPATH/bin/OpenLinkHub
+    install -Dm 755 -t $out/opt/OpenLinkHub $GOPATH/bin/OpenLinkHub
 
-    mkdir -p $out/opt/OpenLinkHub
-    cp -r {database,static,web} $out/opt/OpenLinkHub
+    cp -rt $out/opt/OpenLinkHub database static web
+
+    mkdir -p $out/bin
+    ln -st $out/bin $out/opt/OpenLinkHub/OpenLinkHub
 
     runHook postInstall
   '';
