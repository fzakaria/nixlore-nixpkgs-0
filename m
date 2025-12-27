From: =?utf-8?q?=C5=81ukasz_Stelmach?= <stlman@poczta.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release: read configuration from usual places
Date: Sat, 27 Dec 2025 22:18:42 +0000
Message-ID: <474645.patch.5491381080d5@nixpkgs.nixlore.dev>
In-Reply-To: <474645@nixpkgs.nixlore.dev>
References: <474645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474645/commits/5491381080d5306b5eb298bcd6c4ac539dd6c441
X-GitHub-Login: steelman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable reading configuration from a module pointed by NIXOS_CONFIG
environment variable or <nixos-config> path as other modules do. If,
however, these are not set or set improperly an empty set is used by
default as before.

With this patch it slightly is more convenient to use nixos/release.nix
with nix-build for example to build customized netboot or iso images.
---
 nixos/release.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index 0fcc22981be5..842419db4ae1 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -11,7 +11,9 @@ with import ../lib;
     "x86_64-linux"
     "aarch64-linux"
   ],
-  configuration ? { },
+  configuration ?
+    with (builtins.tryEval (import (maybeEnv "NIXOS_CONFIG" <nixos-config>)));
+    if success then value else { },
 
   # This flag, if set to true, causes the resulting tree of attributes
   # to *not* have a ".${system}" suffixed upon every job name like Hydra
