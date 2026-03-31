From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] debase: fix build with gcc15
Date: Tue, 31 Mar 2026 04:50:10 +0000
Message-ID: <505183.patch.c4dbfa969b1e@nixpkgs.nixlore.dev>
In-Reply-To: <505183@nixpkgs.nixlore.dev>
References: <505183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505183/commits/c4dbfa969b1e759d57708d515a0a151dad5cfd4b
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/debase/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/debase/package.nix b/pkgs/by-name/de/debase/package.nix
index c4e42b702aa5..a4c62745cb7d 100644
--- a/pkgs/by-name/de/debase/package.nix
+++ b/pkgs/by-name/de/debase/package.nix
@@ -1,6 +1,5 @@
 {
   fetchFromGitHub,
-  fetchpatch, # Delete at next version bump.
   lib,
   libgit2,
   stdenv,
@@ -28,6 +27,10 @@ stdenv.mkDerivation rec {
     substituteInPlace Makefile \
       --replace-fail 'git rev-parse HEAD' 'echo aa083074d67938d50336bd3737c960b038d91134' \
       --replace-fail '$(GITHASHHEADER): .git/HEAD .git/index' '$(GITHASHHEADER):'
+
+    # fix build with gcc15
+    substituteInPlace lib/Makefile \
+      --replace-fail './configure' './configure cf_cv_type_of_bool=bool'
   '';
 
   patches = [
