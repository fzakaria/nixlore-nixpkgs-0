From: =?utf-8?q?Iv=C3=A1n_SZKIBA?= <szkiba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xk6: set version via ldflags at build time
Date: Tue, 22 Sep 2026 13:16:23 +0000
Message-ID: <565840.patch.2cd85f6a9b35@nixpkgs.nixlore.dev>
In-Reply-To: <565840@nixpkgs.nixlore.dev>
References: <565840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565840/commits/2cd85f6a9b3503a256ea23eaadb2e6531fc1dc67
X-GitHub-Login: szkiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix's fetchFromGitHub does not preserve the .git directory, so Go's
VCS build-info stamping never populates buildInfo.Main.Version at
runtime, making `xk6 version` report the hardcoded "0.0.0-devel"
fallback. xk6 supports overriding this via -X on the internal/cmd
package-level `version` var, the same mechanism its own goreleaser
config uses.

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/xk/xk6/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xk/xk6/package.nix b/pkgs/by-name/xk/xk6/package.nix
index 39d74becca27..e104e1b98e89 100644
--- a/pkgs/by-name/xk/xk6/package.nix
+++ b/pkgs/by-name/xk/xk6/package.nix
@@ -22,6 +22,8 @@ buildGoModule rec {
 
   subPackages = [ "cmd/xk6" ];
 
+  ldflags = [ "-X go.k6.io/xk6/internal/cmd.version=${version}" ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
