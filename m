From: "DSeeLP" <46624152+DSeeLP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dart.fetchGitHashesScript: fetch submodules to match behavior of fetchgit
Date: Sun, 22 Mar 2026 22:16:18 +0000
Message-ID: <502322.patch.d777e6d6e44f@nixpkgs.nixlore.dev>
In-Reply-To: <502322@nixpkgs.nixlore.dev>
References: <502322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502322/commits/d777e6d6e44fee9a3d350ac763d739bd2d6844f4
X-GitHub-Login: DSeeLP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dart/fetch-git-hashes.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dart/fetch-git-hashes.py b/pkgs/development/compilers/dart/fetch-git-hashes.py
index b2b3f67746db..fdb34830bc12 100755
--- a/pkgs/development/compilers/dart/fetch-git-hashes.py
+++ b/pkgs/development/compilers/dart/fetch-git-hashes.py
@@ -9,7 +9,7 @@ from pathlib import Path
 
 def fetch_git_hash(url: str, rev: str) -> str:
     result = subprocess.run(
-        ["nix-prefetch-git", "--url", url, "--rev", rev],
+        ["nix-prefetch-git", "--fetch-submodules", "--url", url, "--rev", rev],
         capture_output=True,
         text=True,
         check=True,
