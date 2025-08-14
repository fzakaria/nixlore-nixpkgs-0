From: "lzcunt" <lzcunt@rawr.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchgit: fetch SSH submodules as HTTPS
Date: Thu, 14 Aug 2025 14:00:53 +0000
Message-ID: <433681.patch.54b2a476bf6f@nixpkgs.nixlore.dev>
In-Reply-To: <433681@nixpkgs.nixlore.dev>
References: <433681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433681/commits/54b2a476bf6fb6ab6bf6fc17db782385421462db
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it so that SSH URLs in .gitmodules will be replaced with
HTTPS equivalents. This removes the unnecessary dependency on OpenSSH
just to fetch submodules.
---
 pkgs/build-support/fetchgit/nix-prefetch-git | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index 7f3616af92fc..b61345ddb2d4 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -225,6 +225,8 @@ checkout_ref(){
 
 # Update submodules
 init_submodules(){
+    sed -i -E 's,url = [^@]+@([^:]+):([^/]+)/([^ ]+)\.git,url = https://\1/\2/\3.git,g' .gitmodules
+
     # shallow with leaveDotGit will change hashes
     [[ -z "$deepClone" ]] && [[ -z "$leaveDotGit" ]] && \
     clean_git submodule update --init --recursive --checkout -j ${NIX_BUILD_CORES:-1} --progress --depth 1 || \
