From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tandoor-recipes: fix update script
Date: Thu, 27 Nov 2025 22:20:37 +0000
Message-ID: <465754.patch.88dc71c83d11@nixpkgs.nixlore.dev>
In-Reply-To: <465754@nixpkgs.nixlore.dev>
References: <465754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465754/commits/88dc71c83d1183b58c6b99552424176cf9903868
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 563f10c0bb5d2a6ded7202c92126478a7e0e0dac)
---
 pkgs/by-name/ta/tandoor-recipes/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tandoor-recipes/update.sh b/pkgs/by-name/ta/tandoor-recipes/update.sh
index ee0d655b89db..7b5c3a5df9b1 100755
--- a/pkgs/by-name/ta/tandoor-recipes/update.sh
+++ b/pkgs/by-name/ta/tandoor-recipes/update.sh
@@ -29,7 +29,7 @@ tmpdir=$(mktemp -d)
 trap 'rm -rf "$tmpdir"' EXIT
 
 pushd "$tmpdir"
-wget "${TOKEN_ARGS[@]}" "$package_src/vue/yarn.lock"
+wget "${TOKEN_ARGS[@]}" "$package_src/vue3/yarn.lock"
 yarn_hash=$(prefetch-yarn-deps yarn.lock)
 popd
 
