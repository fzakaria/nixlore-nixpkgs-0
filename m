From: =?utf-8?q?Galder_Zamarre=C3=B1o?= <galder@ibm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] incus-spawn: update for git-remote-isx needs to ignore same hash
Date: Mon, 10 Aug 2026 09:17:56 +0000
Message-ID: <551065.patch.59975783b5a8@nixpkgs.nixlore.dev>
In-Reply-To: <551065@nixpkgs.nixlore.dev>
References: <551065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551065/commits/59975783b5a8fe6bf3c87bd40d7dc307ca078ad1
X-GitHub-Login: galderz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/incus-spawn/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/incus-spawn/package.nix b/pkgs/by-name/in/incus-spawn/package.nix
index 4c30ab09fad2..df6824faf752 100644
--- a/pkgs/by-name/in/incus-spawn/package.nix
+++ b/pkgs/by-name/in/incus-spawn/package.nix
@@ -102,7 +102,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
           echo "incus-spawn is already at $NEW_VERSION"
           exit 0
       fi
-      update-source-version incus-spawn "$NEW_VERSION" --source-key="git-remote-isx"
+      update-source-version incus-spawn "$NEW_VERSION" --source-key="git-remote-isx" --ignore-same-hash
       for platform in ${lib.escapeShellArgs finalAttrs.meta.platforms}; do
         update-source-version incus-spawn "$NEW_VERSION" --ignore-same-version --source-key="sources.$platform"
       done
