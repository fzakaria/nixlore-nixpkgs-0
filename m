From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clive: adapt version format to fix update notifier
Date: Wed, 29 Oct 2025 10:02:36 +0000
Message-ID: <456694.patch.c39da4851e5d@nixpkgs.nixlore.dev>
In-Reply-To: <456694@nixpkgs.nixlore.dev>
References: <456694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456694/commits/c39da4851e5d23717cf9971563015379da70870d
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous format caused false-positive alerts in the update notifier.
The leading "v" is required by golang.org/x/mod/semver.

- https://cs.opensource.google/go/x/mod/+/master:semver/semver.go;l=6-7;drc=5517a715a62aaf2d2ab02e64ce67586c60767e8f
- https://github.com/koki-develop/clive/blob/114553637cf71500c673267ceab7194e06ee2951/.goreleaser.yaml#L10
- https://github.com/koki-develop/clive/blob/114553637cf71500c673267ceab7194e06ee2951/cmd/notify.go#L45-L46
- https://github.com/koki-develop/clive/blob/114553637cf71500c673267ceab7194e06ee2951/internal/util/version.go#L3
---
 pkgs/by-name/cl/clive/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/clive/package.nix b/pkgs/by-name/cl/clive/package.nix
index b91308d2e0f0..37f904d2f3f8 100644
--- a/pkgs/by-name/cl/clive/package.nix
+++ b/pkgs/by-name/cl/clive/package.nix
@@ -29,7 +29,7 @@ buildGoModule rec {
   ];
 
   ldflags = [
-    "-X github.com/koki-develop/clive/cmd.version=${version}"
+    "-X github.com/koki-develop/clive/cmd.version=v${version}"
   ];
 
   postInstall = ''
