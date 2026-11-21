From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] darcs: allow zip-archive >= 0.5
Date: Sat, 21 Nov 2026 12:32:06 +0000
Message-ID: <591265.patch.351e418e2eae@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/351e418e2eaec19f5ac171db6c99443d6c142efe
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did not test any functionality, just compilation. Read through
changelog, nothing really stood out, but that doesn't have to mean
anything.
---
 .../haskell-modules/configuration-common.nix          |  1 +
 .../patches/darcs-zip-archive-0.5.patch               | 11 +++++++++++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/development/haskell-modules/patches/darcs-zip-archive-0.5.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 56b0cb8014bb..44cf0674b17a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2222,6 +2222,7 @@ with haskellLib;
       # Allow tls >= 2.2, http-client-tls >= 0.4
       # https://hub.darcs.net/darcs/darcs-screened/patch/523d0a3a5480024ea35fd5d17b35a05e9d3334a0
       ./patches/darcs-tls-2.2.patch
+      ./patches/darcs-zip-archive-0.5.patch
     ])
   ];
 
diff --git a/pkgs/development/haskell-modules/patches/darcs-zip-archive-0.5.patch b/pkgs/development/haskell-modules/patches/darcs-zip-archive-0.5.patch
new file mode 100644
index 000000000000..678ed2c29037
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/darcs-zip-archive-0.5.patch
@@ -0,0 +1,11 @@
+--- a/darcs.cabal	1970-01-01 01:00:01.000000000 +0100
++++ b/darcs.cabal	2026-11-23 14:19:46.935827774 +0100
+@@ -444,7 +444,7 @@
+     else
+       build-depends:  attoparsec        >= 0.14.4 && < 0.15
+ 
+-    build-depends:    zip-archive       >= 0.3 && < 0.5,
++    build-depends:    zip-archive       >= 0.3 && < 0.6,
+                       async             >= 2.0.2 && < 2.3,
+                       constraints       >= 0.11 && < 0.15,
+                       unix-compat       >= 0.6 && < 0.8,
