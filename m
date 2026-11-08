From: =?utf-8?q?=E6=B3=A5=E9=B0=8D?= <Holiu618@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bcu: fix build on linux
Date: Sun, 08 Nov 2026 10:12:36 +0000
Message-ID: <584887.patch.cf46c73a881b@nixpkgs.nixlore.dev>
In-Reply-To: <584887@nixpkgs.nixlore.dev>
References: <584887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584887/commits/cf46c73a881bbb6983126910821d33f599d54995
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bc/bcu/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bc/bcu/package.nix b/pkgs/by-name/bc/bcu/package.nix
index e96ab8cf142e..bab3a3d63232 100644
--- a/pkgs/by-name/bc/bcu/package.nix
+++ b/pkgs/by-name/bc/bcu/package.nix
@@ -26,7 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace create_version_h.sh \
-      --replace-fail "version=\`git describe --tags --long\`" "version=${finalAttrs.src.tag}"
+      --replace-fail "version=\`git describe --tags --long\`" "version=${finalAttrs.src.tag}" \
+      --replace-fail "echo creating" "#!/bin/sh"$'\n'"echo creating"
   '';
 
   enableParallelBuilding = true;
