From: "Diorman Colmenares" <229201+diorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Try last bun install command that succeeded
Date: Sun, 25 Jan 2026 20:24:45 +0000
Message-ID: <483749.patch.1bafd08e992c@nixpkgs.nixlore.dev>
In-Reply-To: <483749@nixpkgs.nixlore.dev>
References: <483749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483749/commits/1bafd08e992c5167a9466050100091f4aa6c3daa
X-GitHub-Login: diorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index b452d6d02d18..53913c9454cb 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -36,12 +36,15 @@ let
     buildPhase = ''
       runHook preBuild
 
-      bun install \
-        --cpu="*" \
-        --frozen-lockfile \
-        --ignore-scripts \
-        --no-progress \
-        --os="*"
+       export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
+
+       bun install \
+         --filter=./packages/web \
+         --force \
+         --frozen-lockfile \
+         --ignore-scripts \
+         --no-progress \
+         --production
 
       runHook postBuild
     '';
