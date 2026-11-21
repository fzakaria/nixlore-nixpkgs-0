From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] git-annex: stop passing removed magic argument
Date: Sat, 21 Nov 2026 12:31:27 +0000
Message-ID: <591265.patch.d8e88bdfedd2@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/d8e88bdfedd20a4398b60803ab50cba7eeef9dec
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses libmagic (a fork of the magic package) now.
---
 pkgs/development/haskell-modules/configuration-common.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index cb1e628e4b1b..2741cf5b0f84 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -739,11 +739,6 @@ with haskellLib;
     lib.pipe
       (super.git-annex.override {
         file-io = self.filepath-bytestring;
-        # git-annex does not support magic >= 2.0 and doesn't intend to, at least for now.
-        # patching in support is pretty involved and changes in recent versions of magic
-        # are hard to review since it appears to be heavily LLM generated, see git-annex
-        # commits 512f9d6bebd3, ca4bc8f22c417760967b6f.
-        magic = self.magic_1_1;
       })
       [
         (overrideCabal (drv: {
