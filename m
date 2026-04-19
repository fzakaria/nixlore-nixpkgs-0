From: "FlameFlag" <git@ps1.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vorbis-tools: fix Darwin build by setting `-std=gnu17`
Date: Sun, 19 Apr 2026 16:25:36 +0000
Message-ID: <511483.patch.069ff5d2256b@nixpkgs.nixlore.dev>
In-Reply-To: <511483@nixpkgs.nixlore.dev>
References: <511483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511483/commits/069ff5d2256b8393b25dcb8576be047f48f68e02
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refs: https://github.com/NixOS/nixpkgs/issues/511329
---
 pkgs/by-name/vo/vorbis-tools/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/vo/vorbis-tools/package.nix b/pkgs/by-name/vo/vorbis-tools/package.nix
index d31b0425cce1..bcb52282beae 100644
--- a/pkgs/by-name/vo/vorbis-tools/package.nix
+++ b/pkgs/by-name/vo/vorbis-tools/package.nix
@@ -36,6 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
+  configureFlags = [ "CFLAGS=-std=gnu17" ];
+
   meta = {
     description = "Extra tools for Ogg-Vorbis audio codec";
     longDescription = ''
