From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remind: 06.02.08 -> 06.02.10
Date: Mon, 03 Aug 2026 06:24:14 +0000
Message-ID: <548693.patch.eff768ab5754@nixpkgs.nixlore.dev>
In-Reply-To: <548693@nixpkgs.nixlore.dev>
References: <548693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548693/commits/eff768ab5754d6ef5b899a64c330b35c78df7914
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remind/package.nix | 28 ++++++----------------------
 1 file changed, 6 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/re/remind/package.nix b/pkgs/by-name/re/remind/package.nix
index 1170f522679e..ee645772425a 100644
--- a/pkgs/by-name/re/remind/package.nix
+++ b/pkgs/by-name/re/remind/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchzip,
   gitUpdater,
   tk,
   tclPackages,
@@ -12,32 +12,16 @@
       lib.warn "tkremind is deprecated and should be removed; use withGui instead." tkremind
     else
       true,
-  writeText,
 }:
 
 tcl.mkTclDerivation rec {
   pname = "remind";
-  version = "06.02.08";
+  version = "06.02.10";
 
-  src =
-    let
-      domain = "git.skoll.ca";
-      netrc = writeText "netrc" ''
-        machine ${domain}
-        login notabot
-        password notabot
-      '';
-    in
-    fetchFromGitea {
-      inherit domain;
-      owner = "Skollsoft-Public";
-      repo = "Remind";
-      rev = version;
-      hash = "sha256-+5ms52n5W2fmW7YhloB67vI0gF4+q8i1CyciSvY5lg0=";
-      netrcPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
-        cp ${netrc} netrc
-      '';
-    };
+  src = fetchzip {
+    url = "https://dianne.skoll.ca/projects/remind/download/remind-${version}.tar.gz";
+    hash = "sha256-R6kceXLzg5CRMYAgMyhnmKxWT49ayXIFm/IpXuDgl8I=";
+  };
 
   propagatedBuildInputs = lib.optionals withGui [
     tclPackages.tcllib
