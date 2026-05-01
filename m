From: "leigh capili" <leigh@null.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] fluxcd: build with CGO_ENABLED=0 to match upstream
Date: Fri, 01 May 2026 23:03:00 +0000
Message-ID: <515651.patch.ecde868ccbef@nixpkgs.nixlore.dev>
In-Reply-To: <515651@nixpkgs.nixlore.dev>
References: <515651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515651/commits/ecde868ccbef205f2d78949b4358a6b854a414b1
X-GitHub-Login: stealthybox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream Makefile and goreleaser config both build with
CGO_ENABLED=0. This produces a fully static binary and ensures
consistent behavior (e.g., pure-Go DNS resolver) across all
platforms.

(cherry picked from commit 115d1ee263396f8346ffc7481e20f0be336056bd)
---
 pkgs/by-name/fl/fluxcd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fl/fluxcd/package.nix b/pkgs/by-name/fl/fluxcd/package.nix
index e0130e52496d..fc8764d82319 100644
--- a/pkgs/by-name/fl/fluxcd/package.nix
+++ b/pkgs/by-name/fl/fluxcd/package.nix
@@ -39,6 +39,8 @@ buildGo126Module rec {
     rm source/cmd/flux/create_secret_git_test.go
   '';
 
+  env.CGO_ENABLED = 0;
+
   ldflags = [
     "-s"
     "-w"
