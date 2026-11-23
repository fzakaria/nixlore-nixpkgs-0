From: "Alessio Caiazza" <code.git@caiazza.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] undock: drop unnecessary http2legacy tag
Date: Mon, 23 Nov 2026 21:25:16 +0000
Message-ID: <592270.patch.0557cebf6124@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/0557cebf6124a707b3472f407c6b6765421837b5
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/undock/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/un/undock/package.nix b/pkgs/by-name/un/undock/package.nix
index 206667e09445..6c87688790d6 100644
--- a/pkgs/by-name/un/undock/package.nix
+++ b/pkgs/by-name/un/undock/package.nix
@@ -20,10 +20,6 @@ buildGoModule (finalAttrs: {
     "containers_image_openpgp"
     "exclude_graphdriver_btrfs"
     "exclude_graphdriver_devicemapper"
-    # On Go 1.27 the vendored x/net v0.54.0 wraps the standard library's
-    # HTTP/2, which lacks http2.TrailerPrefix, so the vendored grpc v1.80.0
-    # fails to compile. http2legacy keeps x/net's own implementation.
-    "http2legacy" # fix for v0.15.0 - upstream main branch already has the fix
   ];
 
   env.CGO_ENABLED = 0;
