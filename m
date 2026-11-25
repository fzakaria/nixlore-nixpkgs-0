From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wanderer: fix build with Go 1.27
Date: Wed, 25 Nov 2026 21:25:33 +0000
Message-ID: <593294.patch.1ab7576ca65c@nixpkgs.nixlore.dev>
In-Reply-To: <593294@nixpkgs.nixlore.dev>
References: <593294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593294/commits/1ab7576ca65c6612996df5071246965cd8ff0dff
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit f7b2ed1c6cb19ac01979d2e6aff95411fd996d87)
---
 pkgs/by-name/wa/wanderer/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/wa/wanderer/package.nix b/pkgs/by-name/wa/wanderer/package.nix
index 1bfaa965f65f..bc0f87528f62 100644
--- a/pkgs/by-name/wa/wanderer/package.nix
+++ b/pkgs/by-name/wa/wanderer/package.nix
@@ -22,6 +22,13 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-x7NdRBCpDQQ2vvi7sdFevmwi1BxphoqfNK5r6AZExLM=";
 
+  # pocketbase < 0.40 overflows the stack with Go 1.27's json/v2
+  # https://github.com/pocketbase/pocketbase/issues/7811
+  env.GOEXPERIMENT = "nojsonv2";
+
+  # pocketbase/routes runs close to go test's default 10m timeout.
+  checkFlags = [ "-timeout=15m" ];
+
   postInstall = ''
     mv $out/bin/pocketbase $out/bin/wanderer
 
