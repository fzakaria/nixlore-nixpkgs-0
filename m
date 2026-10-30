From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_9: 9.2.0 -> 9.3.3
Date: Fri, 30 Oct 2026 18:18:02 +0000
Message-ID: <576696.r5716756737@nixpkgs.nixlore.dev>
In-Reply-To: <576696@nixpkgs.nixlore.dev>
References: <576696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576696#pullrequestreview-5716756737
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You need to update vendored dependencies of the affected packages. The next diff seems to fix all rebuilds for me:
```diff
diff --git a/pkgs/by-name/fc/fcitx5-mozc/package.nix b/pkgs/by-name/fc/fcitx5-mozc/package.nix
index 2b794801cf0d..ef1d42023f93 100644
--- a/pkgs/by-name/fc/fcitx5-mozc/package.nix
+++ b/pkgs/by-name/fc/fcitx5-mozc/package.nix
@@ -59,7 +59,7 @@ let
       buildInputs
       bazelArgs
       ;
-    hash = "sha256-1Z5lNVNgXRagNCIrTclnXILk/x554/xTZ/AAadNBKJI=";
+    hash = "sha256-POfx1mq/WL903N03XOHxWlJM/aN+IQWu8Uhgp2VBetI=";
   };
 in
 stdenv.mkDerivation {
diff --git a/pkgs/by-name/mo/mozc/package.nix b/pkgs/by-name/mo/mozc/package.nix
index be09f12db089..b8cee234b2d7 100644
--- a/pkgs/by-name/mo/mozc/package.nix
+++ b/pkgs/by-name/mo/mozc/package.nix
@@ -184,7 +184,7 @@ let
       "unix/ibus:ibus_mozc"
       "unix/emacs:mozc_emacs_helper"
     ];
-    hash = "sha256-7qZhXZWxHqAxf6iv7yTX5m1Yjv4B5t4k7dxVJxl/5Q4=";
+    hash = "sha256-+g7qIk3xBETNeVh/PzIXXeFg6qphYBu2SvrgLjyi4ZQ=";
   };
 in
 stdenv.mkDerivation {
```
