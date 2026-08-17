From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/57] unifont: stop propagating the bin output to out
Date: Mon, 17 Aug 2026 11:25:13 +0000
Message-ID: <553626.patch.36c0508fc745@nixpkgs.nixlore.dev>
In-Reply-To: <553626@nixpkgs.nixlore.dev>
References: <553626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553626/commits/36c0508fc745a944ec8da7a510137ac4a1d5cd58
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before:
```
$ nix-store --query --references /nix/store/6qy18gy0p48wmpbnck5wbi9xlybikm26-unifont-17.0.05
/nix/store/vx1iq0xf9xndaqgxb8j1nvg0xhpf0506-unifont-17.0.05-bin
```

After:
```
$ nix-store --query --references /nix/store/vqampy54ia0zyndnl56ks46gnmjsyvxf-unifont-17.0.05
(no output)
```
---
 pkgs/by-name/co/console-setup/package.nix | 2 +-
 pkgs/by-name/un/unifont/package.nix       | 3 +++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/console-setup/package.nix b/pkgs/by-name/co/console-setup/package.nix
index 86bb92949369..06bc9318641f 100644
--- a/pkgs/by-name/co/console-setup/package.nix
+++ b/pkgs/by-name/co/console-setup/package.nix
@@ -26,7 +26,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     bdfresize
     otf2bdf
     perl
-    unifont
+    unifont.bin
   ];
 
   makeFlags = [ "prefix=${placeholder "out"}" ];
diff --git a/pkgs/by-name/un/unifont/package.nix b/pkgs/by-name/un/unifont/package.nix
index 04323ca1cb29..2e21a697c697 100644
--- a/pkgs/by-name/un/unifont/package.nix
+++ b/pkgs/by-name/un/unifont/package.nix
@@ -55,6 +55,9 @@ stdenv.mkDerivation (finalAttrs: {
     "info"
   ];
 
+  # Don't bloat the font output with tools
+  propagatedBuildOutputs = [ ];
+
   passthru.updateScript = ./update.sh;
 
   meta = {
