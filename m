From: "leigh capili" <leigh@null.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] fluxcd: move env variable(s) into env for structuredAttrs
Date: Fri, 01 May 2026 23:02:54 +0000
Message-ID: <515651.patch.8ad8e3c8c5d2@nixpkgs.nixlore.dev>
In-Reply-To: <515651@nixpkgs.nixlore.dev>
References: <515651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515651/commits/8ad8e3c8c5d2b5a4616f7cf7a4b6f4287aea216e
X-GitHub-Login: stealthybox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f71788bb170e539db166f10f4fdefa6264fead64)
---
 pkgs/by-name/fl/fluxcd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/fluxcd/package.nix b/pkgs/by-name/fl/fluxcd/package.nix
index 72e6cb96e78d..e3f0dd3f7435 100644
--- a/pkgs/by-name/fl/fluxcd/package.nix
+++ b/pkgs/by-name/fl/fluxcd/package.nix
@@ -48,7 +48,7 @@ buildGoModule rec {
 
   # Required to workaround test error:
   #   panic: mkdir /homeless-shelter: permission denied
-  HOME = "$TMPDIR";
+  env.HOME = "$TMPDIR";
 
   nativeBuildInputs = [ installShellFiles ];
 
