From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kustomize: return same version as official releases
Date: Sat, 30 Aug 2025 00:40:34 +0000
Message-ID: <438451.patch.6a5cb7d8d6ab@nixpkgs.nixlore.dev>
In-Reply-To: <438451@nixpkgs.nixlore.dev>
References: <438451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438451/commits/6a5cb7d8d6ab50bb2732ccc8312ca95177b8d26c
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some scripts may decide to compare version with an expected one, and
they may assume the version string has the same format as returned by
upstream releases. (I actually hit this scenario in the field.)

Upstream releases use git tag names (with v prefix) [1], so mimicking it
in nixpkgs.

[1]: https://github.com/kubernetes-sigs/kustomize/blob/cd30471046d33b64b3d761d22c63365387dccd02/releasing/create-release.sh#L91
---
 pkgs/development/tools/kustomize/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/kustomize/default.nix b/pkgs/development/tools/kustomize/default.nix
index 4e1da6ecc27d..1580712f559d 100644
--- a/pkgs/development/tools/kustomize/default.nix
+++ b/pkgs/development/tools/kustomize/default.nix
@@ -15,7 +15,7 @@ buildGoModule rec {
     in
     [
       "-s"
-      "-X ${t}.version=${version}"
+      "-X ${t}.version=v${version}" # add 'v' prefix to match official releases
       "-X ${t}.gitCommit=${src.rev}"
     ];
 
