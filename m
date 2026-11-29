From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eden: fix updateScript
Date: Sun, 29 Nov 2026 04:11:41 +0000
Message-ID: <594876.patch.254185f173ff@nixpkgs.nixlore.dev>
In-Reply-To: <594876@nixpkgs.nixlore.dev>
References: <594876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594876/commits/254185f173ff198135ad960ee4168e78996612ad
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ed/eden/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ed/eden/package.nix b/pkgs/by-name/ed/eden/package.nix
index 12bb9e6f4a76..5234523b00ad 100644
--- a/pkgs/by-name/ed/eden/package.nix
+++ b/pkgs/by-name/ed/eden/package.nix
@@ -203,7 +203,8 @@ stdenv.mkDerivation (finalAttrs: {
 
       set -eu -o pipefail
 
-      nix-update eden
+      # upstream has stray tags like test-tag2
+      nix-update eden --version-regex '^v([0-9.]+)$'
       nix-update eden.nx_tzdb
     '';
   };
