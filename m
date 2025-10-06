From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go: document policy for toolchain/builder upgrades on stable release
Date: Mon, 06 Oct 2025 13:39:35 +0000
Message-ID: <449142.patch.ba72858e7ca0@nixpkgs.nixlore.dev>
In-Reply-To: <449142@nixpkgs.nixlore.dev>
References: <449142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449142/commits/ba72858e7ca0d6c211c958ea113079ea4a2696fe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9a30ebc9cb7a77276f3895e0d0f404312fa7282c)
---
 pkgs/build-support/go/README.md | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/go/README.md b/pkgs/build-support/go/README.md
index 89f0f83f019d..ae72d39ca1ee 100644
--- a/pkgs/build-support/go/README.md
+++ b/pkgs/build-support/go/README.md
@@ -14,7 +14,7 @@ We name packages that must be built with the latest toolchain to work as expecte
 
 Go only ever has two supported toolchains. With a new minor release, the second last Go toolchain is automatically end of life, meaning it won't receive security updates anymore.
 
-Based on this, we align on the following policy for toolchain/builder upgrades:
+Based on this, we align on the following policy for toolchain/builder upgrades for the unstable release:
 
 1. Default toolchain (the `go` package) and builder (`buildGoModule`) are upgraded to the latest minor release of Go as soon as it is released.
   As it is a mass rebuild, this package will be made against the `staging` branch.
@@ -41,4 +41,8 @@ Based on this, we align on the following policy for toolchain/builder upgrades:
     If the package won't build with anymore with that builder, the package is marked broken.
     It is the package maintainers responsibility to fix the package and get it working with a supported Go toolchain.
 
+For the stable release, we recognize that (1) removing a Go version, or updating the `go_latest` or `go` packages to a new Go minor release, would be a breaking change, and (2) some packages will need backports (e.g. for security reasons) that require the latest Go version.
+Therefore, on the stable release, new Go versions will be backported to the `release-2x.xx` branch, but the old versions will remain, and `go`, `buildGoModule`, `go_latest`, and `buildGoLatestModule` will remain unchanged.
+However, `rc` versions should not be backported to the stable branch.
+
 [1]: http://go.dev/doc/go1compat
