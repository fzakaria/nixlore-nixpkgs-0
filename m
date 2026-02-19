From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/45] git-vendor: move env vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 16:36:50 +0000
Message-ID: <492165.patch.15a38acc830e@nixpkgs.nixlore.dev>
In-Reply-To: <492165@nixpkgs.nixlore.dev>
References: <492165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492165/commits/15a38acc830e6fd7b08be9189b14526d6d4fd321
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-vendor/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-vendor/package.nix b/pkgs/by-name/gi/git-vendor/package.nix
index b8132fc6cdb2..a4ec7901f9f0 100644
--- a/pkgs/by-name/gi/git-vendor/package.nix
+++ b/pkgs/by-name/gi/git-vendor/package.nix
@@ -29,9 +29,11 @@ stdenv.mkDerivation {
     "out"
   ];
 
-  PREFIX = (placeholder "out");
-  BINPREFIX = "${placeholder "bin"}/bin";
-  MANPREFIX = "${placeholder "man"}/share/man/man1";
+  env = {
+    PREFIX = (placeholder "out");
+    BINPREFIX = "${placeholder "bin"}/bin";
+    MANPREFIX = "${placeholder "man"}/share/man/man1";
+  };
 
   buildInputs = [
     # stubbing out a `git config` check that `make install` tries to do
