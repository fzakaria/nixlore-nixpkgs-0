From: =?utf-8?q?Philippe_H=C3=BCrlimann?= <p@hurlimann.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana-alloy: Add option to use LLD for linking
Date: Fri, 05 Dec 2025 01:39:23 +0000
Message-ID: <467969.patch.508b781f602f@nixpkgs.nixlore.dev>
In-Reply-To: <467969@nixpkgs.nixlore.dev>
References: <467969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467969/commits/508b781f602fcc045b944072f27334607cb25116
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use LLD by default on armv7. The BFD linker has issues linking this
package on that platform.
---
 pkgs/by-name/gr/grafana-alloy/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
index 75bbce55ca3c..e928bd3b5977 100644
--- a/pkgs/by-name/gr/grafana-alloy/package.nix
+++ b/pkgs/by-name/gr/grafana-alloy/package.nix
@@ -13,6 +13,8 @@
   nix-update-script,
   installShellFiles,
   testers,
+  lld,
+  useLLD ? stdenv.hostPlatform.isArmv7,
 }:
 
 buildGoModule (finalAttrs: {
@@ -34,7 +36,10 @@ buildGoModule (finalAttrs: {
     yarn
     nodejs
     installShellFiles
-  ];
+  ]
+  ++ lib.optionals useLLD [ lld ];
+
+  env = lib.optionalAttrs useLLD { NIX_CFLAGS_LINK = "-fuse-ld=lld"; };
 
   ldflags =
     let
