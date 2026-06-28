From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] r2modman: rip out update banner component from build
Date: Sun, 28 Jun 2026 15:11:45 +0000
Message-ID: <536333.patch.a48d5816de64@nixpkgs.nixlore.dev>
In-Reply-To: <536333@nixpkgs.nixlore.dev>
References: <536333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536333/commits/a48d5816de643915978c47d573dc78a884bb86c4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e99b9048117a335b51fe152cb709a44bfbe5d139)
---
 pkgs/by-name/r2/r2modman/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/r2/r2modman/package.nix b/pkgs/by-name/r2/r2modman/package.nix
index 5abe5d613f8e..cb9a46cc2057 100644
--- a/pkgs/by-name/r2/r2modman/package.nix
+++ b/pkgs/by-name/r2/r2modman/package.nix
@@ -56,6 +56,11 @@ stdenv.mkDerivation (finalAttrs: {
     ELECTRON_SKIP_BINARY_DOWNLOAD = true;
   };
 
+  postPatch = ''
+    # Hide update banner
+    echo "<template></template>" > src/components/banner/ManagerUpdateBanner.vue
+  '';
+
   buildPhase = ''
     runHook preBuild
 
