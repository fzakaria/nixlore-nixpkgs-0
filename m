From: "Mathieu Post" <mathieupost@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipsw: 3.1.673 -> 3.1.736
Date: Sun, 11 Oct 2026 23:23:09 +0000
Message-ID: <573010.patch.bb1f89b2f0a7@nixpkgs.nixlore.dev>
In-Reply-To: <573010@nixpkgs.nixlore.dev>
References: <573010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573010/commits/bb1f89b2f0a7e38b2c16694ab749a6e5f6601c6d
X-GitHub-Login: m9tdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use proxyVendor: in newer releases, files behind the sandbox build tag
import ipsw's closed-source pkg/sandbox, which is not in the repository,
and go mod vendor fails on it.

Also fix the version flags (AppVersion==3.1.673 printed "=3.1.673").
---
 pkgs/by-name/ip/ipsw/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ip/ipsw/package.nix b/pkgs/by-name/ip/ipsw/package.nix
index 11fea3220029..9b9ed2e803fa 100644
--- a/pkgs/by-name/ip/ipsw/package.nix
+++ b/pkgs/by-name/ip/ipsw/package.nix
@@ -6,23 +6,27 @@
 }:
 
 buildGoModule (finalAttrs: {
-  version = "3.1.673";
+  version = "3.1.736";
   pname = "ipsw";
 
   src = fetchFromGitHub {
     owner = "blacktop";
     repo = "ipsw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oK1pEqYTA+XQObjuf9QSvXOXFR3iQH6ZwvpD0M/IIJY=";
+    hash = "sha256-HTPGSycl1HAGqxHZWPwJ5l518/57i0qI5O5NMuvEyxw=";
   };
 
-  vendorHash = "sha256-PELTN64zUUEQ3JhICRPWxAEM8j321T2h3q3lXb5qRQc=";
+  # Files behind the `sandbox` build tag import the closed-source pkg/sandbox,
+  # which is not in the repository. `go mod vendor` resolves the imports of
+  # every build tag and fails; `go mod download` does not.
+  proxyVendor = true;
+  vendorHash = "sha256-zj9iBRWjYdX2uZ2r9ebe4oUT89hTfO8RICEPK05Vpeo=";
 
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/blacktop/ipsw/cmd/ipsw/cmd.AppVersion==${finalAttrs.version}"
-    "-X github.com/blacktop/ipsw/cmd/ipsw/cmd.AppBuildCommit==${finalAttrs.src.tag}"
+    "-X github.com/blacktop/ipsw/cmd/ipsw/cmd.AppVersion=${finalAttrs.version}"
+    "-X github.com/blacktop/ipsw/cmd/ipsw/cmd.AppBuildCommit=${finalAttrs.src.tag}"
   ];
 
   subPackages = [
