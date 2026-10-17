From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flutter: skip making Git repo deterministic
Date: Sat, 17 Oct 2026 19:24:39 +0000
Message-ID: <575372.patch.feb24aa60343@nixpkgs.nixlore.dev>
In-Reply-To: <575372@nixpkgs.nixlore.dev>
References: <575372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575372/commits/feb24aa603432159e40669838da41cbe2f656f35
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build process for Flutter includes creating a Git repository, then
running the `make_deterministic_repo` function from Nixpkgs' `fetchgit`
on that repository.  However, the repository doesn't directly impact
anything in the final output, so there's no benefit to calling the
function.  Further, `make_deterministic_repo` doesn't work when using
versions of Git compiled with breaking changes (that is, the changes
that are currently opt-in, but will be required by Git v3).

Avoid the unnecessary work and work around `make_deterministic_repo`
being broken with some builds of Git by removing this step.

Fixes #575366
---
 pkgs/development/compilers/flutter/flutter.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index 0caafec14a1e..6f475c418c13 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -77,7 +77,6 @@ let
       GIT_AUTHOR_EMAIL= GIT_COMMITTER_EMAIL= \
       GIT_AUTHOR_DATE='1/1/1970 00:00:00 +0000' GIT_COMMITTER_DATE='1/1/1970 00:00:00 +0000' \
         git commit --allow-empty --message="Initial commit"
-      (. '${../../../build-support/fetchgit/deterministic-git}'; make_deterministic_repo .)
     ''
     + ''
       mkdir --parents bin/cache
