From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/33] git: use bashNonInteractive
Date: Thu, 17 Sep 2026 10:09:14 +0000
Message-ID: <564161.patch.b19eb68fae1d@nixpkgs.nixlore.dev>
In-Reply-To: <564161@nixpkgs.nixlore.dev>
References: <564161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564161/commits/b19eb68fae1d74b4d1d5f0ffc946aafeee2d92b4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index 49819f79fe6a..44490a4ff340 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -16,7 +16,7 @@
   coreutils, # needed at runtime by git-filter-branch etc
   openssh,
   pcre2,
-  bash,
+  bashNonInteractive,
   asciidoc,
   texinfo,
   xmlto,
@@ -200,7 +200,7 @@ stdenv.mkDerivation (finalAttrs: {
     zlib-ng
     expat
     (if stdenv.hostPlatform.isFreeBSD then libiconvReal else libiconv)
-    bash
+    bashNonInteractive
   ]
   ++ lib.optionals pythonSupport [ python3 ]
   ++ lib.optionals perlSupport [ perlPackages.perl ]
