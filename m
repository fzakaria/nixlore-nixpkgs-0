From: "leigh capili" <leigh@null.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluxcd: build with CGO_ENABLED=0 to match upstream
Date: Sat, 02 May 2026 04:59:07 +0000
Message-ID: <515746.patch.115d1ee26339@nixpkgs.nixlore.dev>
In-Reply-To: <515746@nixpkgs.nixlore.dev>
References: <515746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515746/commits/115d1ee263396f8346ffc7481e20f0be336056bd
X-GitHub-Login: stealthybox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream Makefile and goreleaser config both build with
CGO_ENABLED=0. This produces a fully static binary and ensures
consistent behavior (e.g., pure-Go DNS resolver) across all
platforms.
---
 pkgs/by-name/fl/fluxcd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fl/fluxcd/package.nix b/pkgs/by-name/fl/fluxcd/package.nix
index 96eae97cadb1..33938de14a40 100644
--- a/pkgs/by-name/fl/fluxcd/package.nix
+++ b/pkgs/by-name/fl/fluxcd/package.nix
@@ -39,6 +39,8 @@ buildGoModule rec {
     rm source/cmd/flux/create_secret_git_test.go
   '';
 
+  env.CGO_ENABLED = 0;
+
   ldflags = [
     "-s"
     "-w"
