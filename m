From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gif2apng: enable strictDeps
Date: Sun, 01 Nov 2026 18:13:55 +0000
Message-ID: <581867.patch.523cd52849c9@nixpkgs.nixlore.dev>
In-Reply-To: <581867@nixpkgs.nixlore.dev>
References: <581867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581867/commits/523cd52849c9dc9d1920446dcb1fb6348dd6f4b4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gif2apng/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gi/gif2apng/package.nix b/pkgs/by-name/gi/gif2apng/package.nix
index c23a40768a86..83be83a898cc 100644
--- a/pkgs/by-name/gi/gif2apng/package.nix
+++ b/pkgs/by-name/gi/gif2apng/package.nix
@@ -46,6 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
     zopfli
   ];
 
+  strictDeps = true;
+
   buildFlags = [ "LIBS=-lzopfli -lstdc++ -lz" ];
 
   makeFlags = [ "CC=${stdenv.cc.targetPrefix}c++" ];
