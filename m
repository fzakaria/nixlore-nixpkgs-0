From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] navidrome: breakfix for cgo flag issue in 25.11-release
Date: Mon, 23 Feb 2026 15:21:31 +0000
Message-ID: <493362.patch.f899a3adc8b0@nixpkgs.nixlore.dev>
In-Reply-To: <493362@nixpkgs.nixlore.dev>
References: <493362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493362/commits/f899a3adc8b014226ea3d7bc3ea49e55b31c8da8
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: Only broken in release-25.11
---
 pkgs/by-name/na/navidrome/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/na/navidrome/package.nix b/pkgs/by-name/na/navidrome/package.nix
index d1529a52d775..6f8885e18ef7 100644
--- a/pkgs/by-name/na/navidrome/package.nix
+++ b/pkgs/by-name/na/navidrome/package.nix
@@ -60,7 +60,12 @@ buildGoModule (finalAttrs: {
     "-X github.com/navidrome/navidrome/consts.gitTag=v${finalAttrs.version}"
   ];
 
-  CGO_CFLAGS = lib.optionals stdenv.cc.isGNU [ "-Wno-return-local-addr" ];
+  env = lib.optionalAttrs stdenv.cc.isGNU {
+    CGO_CFLAGS = toString [ "-Wno-return-local-addr" ];
+    # Workaround for https://github.com/golang/go/issues/77387
+    # Remove when go1.25.8 has been merged into release-25.11
+    CGO_CFLAGS_ALLOW = "--define-prefix";
+  };
 
   postPatch = ''
     patchShebangs ui/bin/update-workbox.sh
