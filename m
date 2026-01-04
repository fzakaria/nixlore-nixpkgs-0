From: "ryneeverett" <ryneeverett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exaile: Fix translationSupport feature flag
Date: Sun, 04 Jan 2026 18:23:41 +0000
Message-ID: <476920.patch.b031240f6330@nixpkgs.nixlore.dev>
In-Reply-To: <476920@nixpkgs.nixlore.dev>
References: <476920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476920/commits/b031240f633014c15920eeda1227fee053de2b6c
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting this flag to false had no effect, which I hadn't realized
because gettext seems to be in the build environment by default.
Modifying the make target is necessary to actually build without
translations.

Also, remove PYTHONPATH patch which is no longer necessary for tests.
---
 pkgs/by-name/ex/exaile/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/exaile/package.nix b/pkgs/by-name/ex/exaile/package.nix
index c339b4192f91..3b094eaff9f9 100644
--- a/pkgs/by-name/ex/exaile/package.nix
+++ b/pkgs/by-name/ex/exaile/package.nix
@@ -97,9 +97,12 @@ stdenv.mkDerivation (finalAttrs: {
     "PREFIX=${placeholder "out"}"
   ];
 
+  installTargets = if translationSupport then "install" else "install_no_locale";
+
+  preBuild = if translationSupport then "" else "buildFlagsArray+=(all_no_locale)";
+
   doCheck = true;
   preCheck = ''
-    substituteInPlace Makefile --replace "PYTHONPATH=$(shell pwd)" "PYTHONPATH=$PYTHONPATH:$(shell pwd)"
     export PYTEST="py.test"
     export XDG_CACHE_HOME=$(mktemp -d)
   '';
