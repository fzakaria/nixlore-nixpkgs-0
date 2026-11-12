From: "Alessio Caiazza" <code.git@caiazza.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] undock: fix build with Go 1.27
Date: Thu, 12 Nov 2026 17:37:02 +0000
Message-ID: <587277.patch.027238e82a58@nixpkgs.nixlore.dev>
In-Reply-To: <587277@nixpkgs.nixlore.dev>
References: <587277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587277/commits/027238e82a581c69f629f8146bbb7d009ebc6eed
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Go 1.27 the vendored x/net v0.54.0 wraps the standard library's
HTTP/2, which lacks http2.TrailerPrefix, so the vendored grpc v1.80.0
fails to compile. http2legacy keeps x/net's own implementation.
---
 pkgs/by-name/un/undock/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/un/undock/package.nix b/pkgs/by-name/un/undock/package.nix
index 1d1a8f76463d..5c2a171a8a39 100644
--- a/pkgs/by-name/un/undock/package.nix
+++ b/pkgs/by-name/un/undock/package.nix
@@ -20,6 +20,10 @@ buildGoModule (finalAttrs: {
     "containers_image_openpgp"
     "exclude_graphdriver_btrfs"
     "exclude_graphdriver_devicemapper"
+    # On Go 1.27 the vendored x/net v0.54.0 wraps the standard library's
+    # HTTP/2, which lacks http2.TrailerPrefix, so the vendored grpc v1.80.0
+    # fails to compile. http2legacy keeps x/net's own implementation.
+    "http2legacy" # fix for v0.14.1 - upstream main branch already has the fix
   ];
 
   env.CGO_ENABLED = 0;
