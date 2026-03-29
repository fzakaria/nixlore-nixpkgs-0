From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samba: fix nmbd crash by disabling strictflexarrays1 hardening
Date: Sun, 29 Mar 2026 19:19:44 +0000
Message-ID: <504784.patch.5f99649caefd@nixpkgs.nixlore.dev>
In-Reply-To: <504784@nixpkgs.nixlore.dev>
References: <504784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504784/commits/5f99649caefd0559ed1db1b2cfbeece99f4bdd4f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/samba/4.x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 8828a1ec1bfb..a0a6052ed342 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -277,6 +277,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  hardeningDisable = [ "strictflexarrays1" ];
+
   preBuild = ''
     export MAKEFLAGS="-j $NIX_BUILD_CORES"
   '';
