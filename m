From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libidn2: modernize non-bootstrap build, fix comment
Date: Mon, 31 Aug 2026 10:09:28 +0000
Message-ID: <558336.patch.6fd929011884@nixpkgs.nixlore.dev>
In-Reply-To: <558336@nixpkgs.nixlore.dev>
References: <558336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558336/commits/6fd929011884f9f8494d5b03b986f92a20fbcc62
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libidn2/default.nix                | 2 +-
 pkgs/development/libraries/libidn2/no-bootstrap-reference.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libidn2/default.nix b/pkgs/development/libraries/libidn2/default.nix
index 8b34a2842082..ae1893635c7d 100644
--- a/pkgs/development/libraries/libidn2/default.nix
+++ b/pkgs/development/libraries/libidn2/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   strictDeps = true;
-  # Beware: non-bootstrap libidn2 is overridden by ./hack.nix
+  # Beware: non-bootstrap libidn2 is overridden by ./no-bootstrap-reference.nix
   outputs = [
     "bin"
     "dev"
diff --git a/pkgs/development/libraries/libidn2/no-bootstrap-reference.nix b/pkgs/development/libraries/libidn2/no-bootstrap-reference.nix
index 8e918e04ff0c..8bde788e1373 100644
--- a/pkgs/development/libraries/libidn2/no-bootstrap-reference.nix
+++ b/pkgs/development/libraries/libidn2/no-bootstrap-reference.nix
@@ -39,9 +39,9 @@ runCommandLocal "${libidn2.pname}-${libidn2.version}"
     cp -r '${libidn2.dev}' "$dev"
     chmod +w "$dev"/nix-support/propagated-build-inputs
     substituteInPlace "$dev"/nix-support/propagated-build-inputs \
-      --replace '${libidn2.bin}' "$bin"
+      --replace-fail '${libidn2.bin}' "$bin"
     substituteInPlace "$dev"/lib/pkgconfig/libidn2.pc \
-      --replace '${libidn2.dev}' "$dev"
+      --replace-fail '${libidn2.dev}' "$dev"
 
     ln -s '${libidn2.out}' "$out" # it's hard to be without any $out
   ''
