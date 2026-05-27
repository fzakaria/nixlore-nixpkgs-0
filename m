From: =?utf-8?q?Isma=C3=ABl_Bouya?= <ismael.bouya@normalesup.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix: bitlbee-plugins buildInputs should not be nested
Date: Wed, 27 May 2026 08:37:01 +0000
Message-ID: <524735.patch.892ae6ab82c2@nixpkgs.nixlore.dev>
In-Reply-To: <524735@nixpkgs.nixlore.dev>
References: <524735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524735/commits/892ae6ab82c2585e2b635adad723d241aeed2da9
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

plugins is a list, so it should not get nested in the buildInputs arrays.

Ref: warning shown at build time:
Dependency of package 'bitlbee-plugins' uses a nested list in attribute 'buildInputs'. This is deprecated as of Nixpkgs release 26.05, and support will be removed in a future nixpkgs release.
---
 .../networking/instant-messengers/bitlbee/plugins.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/bitlbee/plugins.nix b/pkgs/applications/networking/instant-messengers/bitlbee/plugins.nix
index 81289e43c566..38f350bedf7d 100644
--- a/pkgs/applications/networking/instant-messengers/bitlbee/plugins.nix
+++ b/pkgs/applications/networking/instant-messengers/bitlbee/plugins.nix
@@ -10,8 +10,8 @@ runCommandLocal "bitlbee-plugins"
     inherit plugins;
     buildInputs = [
       bitlbee
-      plugins
-    ];
+    ]
+    ++ plugins;
   }
   ''
     mkdir -p $out/lib/bitlbee
