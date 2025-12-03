From: "Sanket Dalvi" <36796116+sank8dalvi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Replace gitignoreRecursiveSource with recursive filter
Date: Wed, 03 Dec 2025 05:07:02 +0000
Message-ID: <467375.patch.4e71a0c5b8f6@nixpkgs.nixlore.dev>
In-Reply-To: <467375@nixpkgs.nixlore.dev>
References: <467375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467375/commits/4e71a0c5b8f60fa504461381a966083a735ffba7
X-GitHub-Login: sank8dalvi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gitignoreRecursiveSource` is incorrectly using `gitignoreFilterSourcePure` filter which doesn't work as expected.
There is a already defined `gitignoreFilterRecursiveSource` which should have been used here and it's not being used anywhere which seems like a code bug as the intention must have been to use `gitignoreFilterRecursiveSource` filter for `gitignoreRecursiveSource`
Make this change is working as expected and recursively ignoring the .gitignore files as expected
---
 pkgs/build-support/nix-gitignore/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/nix-gitignore/default.nix b/pkgs/build-support/nix-gitignore/default.nix
index fa9bbc1ca8c4..67c6b52d4059 100644
--- a/pkgs/build-support/nix-gitignore/default.nix
+++ b/pkgs/build-support/nix-gitignore/default.nix
@@ -254,5 +254,5 @@ rec {
     else
       gitignoreFilterSource (_: _: true) patterns;
 
-  gitignoreRecursiveSource = gitignoreFilterSourcePure (_: _: true);
+  gitignoreRecursiveSource = gitignoreFilterRecursiveSource (_: _: true);
 }
