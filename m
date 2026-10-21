From: "Justin McIntyre" <52301413+FFX3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools.buildLayeredImage: isolate fakeRootCommands in subshell
Date: Wed, 21 Oct 2026 13:44:47 +0000
Message-ID: <576840.patch.b76cd87c6556@nixpkgs.nixlore.dev>
In-Reply-To: <576840@nixpkgs.nixlore.dev>
References: <576840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576840/commits/b76cd87c65564436ae939198055e6d8e2ce0509d
X-GitHub-Login: FFX3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 8efa2aedc601..f68910df9add 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -1098,7 +1098,7 @@ rec {
                 proot -r $PWD/old_out ${bind-paths} --pwd=/ fakeroot bash -e -c '
                   if [ -e "$NIX_ATTRS_SH_FILE" ]; then . "$NIX_ATTRS_SH_FILE"; fi
                   source $stdenv/setup
-                  eval "$fakeRootCommands"
+                  (eval "$fakeRootCommands")
                   tar \
                     --sort name \
                     --exclude=./dev \
@@ -1117,7 +1117,7 @@ rec {
                   if [ -e "$NIX_ATTRS_SH_FILE" ]; then . "$NIX_ATTRS_SH_FILE"; fi
                   source $stdenv/setup
                   cd old_out
-                  eval "$fakeRootCommands"
+                  (eval "$fakeRootCommands")
                   tar \
                     --sort name \
                     --numeric-owner --mtime "@$SOURCE_DATE_EPOCH" \
