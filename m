From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.omnigres: unpin clang_18
Date: Thu, 20 Aug 2026 11:02:26 +0000
Message-ID: <554661.patch.256bd460bcf4@nixpkgs.nixlore.dev>
In-Reply-To: <554661@nixpkgs.nixlore.dev>
References: <554661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554661/commits/256bd460bcf43a3d1b680edfab84679a7789c8eb
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we are having trouble ascertaining *why* this this was originally pinned
at all, given that this was added in the init of omnigres and the init
pr does not seem to offer more clarity on why this is. given that it
still builds with an unpinned clang, we simply unpin and let it use the
default version of clang, which helps reduce compiler version
proliferation and prepared for the drop of llvm 18.

frankly, we are not entirely sure why this has a clang dependency at
all, and it seems to build just fine without it. if this is supposed
to be built with clang, it seems that it should be using `clangStdenv`
or `llvmPackages_NN.stdenv` in some form, but that does not seem to be
the case. however, without further domain expertise we're not inclined
to just remove the dependency. we would be more than happy for someone
more familiar to tell us that this can simply be dropped.
---
 pkgs/servers/sql/postgresql/ext/omnigres.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
index 5564d58afe0e..082705f23b6c 100644
--- a/pkgs/servers/sql/postgresql/ext/omnigres.nix
+++ b/pkgs/servers/sql/postgresql/ext/omnigres.nix
@@ -1,6 +1,6 @@
 {
   brotli,
-  clang_18,
+  clang,
   cmake,
   fetchFromGitHub,
   flex,
@@ -58,7 +58,7 @@ postgresqlBuildExtension (finalAttrs: {
   strictDeps = true;
 
   nativeBuildInputs = [
-    clang_18
+    clang
     cmake
     flex
     netcat
