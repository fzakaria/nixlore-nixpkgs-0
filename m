From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gerrit/generic: Add an EOL flag to the generic function
Date: Thu, 12 Nov 2026 14:44:05 +0000
Message-ID: <587222.patch.a4e7f7e600bd@nixpkgs.nixlore.dev>
In-Reply-To: <587222@nixpkgs.nixlore.dev>
References: <587222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587222/commits/a4e7f7e600bd40e8e4ad4d4b5af90824d5d6cfd4
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It allows easily marking EOL versions as such.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/ge/gerrit/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ge/gerrit/generic.nix b/pkgs/by-name/ge/gerrit/generic.nix
index 3dac7c181b80..0badc6edc861 100644
--- a/pkgs/by-name/ge/gerrit/generic.nix
+++ b/pkgs/by-name/ge/gerrit/generic.nix
@@ -6,6 +6,7 @@
   nixosTests,
   stdenvNoCC,
   version,
+  isEOL ? false,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -67,5 +68,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       felixsinger
     ];
     platforms = lib.platforms.unix;
+    knownVulnerabilities = (lib.optional isEOL "Gerrit version ${finalAttrs.version} is EOL");
   };
 })
