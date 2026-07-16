From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remind: 06.02.07 -> 06.02.08
Date: Thu, 16 Jul 2026 02:10:17 +0000
Message-ID: <542436.patch.f5e2e8d04dfd@nixpkgs.nixlore.dev>
In-Reply-To: <542436@nixpkgs.nixlore.dev>
References: <542436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542436/commits/f5e2e8d04dfdfcc0fd23f5aff9623172be9d8f21
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remind/package.nix | 29 +++++++++++++++++++++--------
 1 file changed, 21 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/re/remind/package.nix b/pkgs/by-name/re/remind/package.nix
index 1c331eaef24a..1170f522679e 100644
--- a/pkgs/by-name/re/remind/package.nix
+++ b/pkgs/by-name/re/remind/package.nix
@@ -12,19 +12,32 @@
       lib.warn "tkremind is deprecated and should be removed; use withGui instead." tkremind
     else
       true,
+  writeText,
 }:
 
 tcl.mkTclDerivation rec {
   pname = "remind";
-  version = "06.02.07";
+  version = "06.02.08";
 
-  src = fetchFromGitea {
-    domain = "git.skoll.ca";
-    owner = "Skollsoft-Public";
-    repo = "Remind";
-    rev = version;
-    hash = "sha256-5Cg7UdftyzjQg7pdewc7z8SfA3jtXQdPboXs9V/vDDo=";
-  };
+  src =
+    let
+      domain = "git.skoll.ca";
+      netrc = writeText "netrc" ''
+        machine ${domain}
+        login notabot
+        password notabot
+      '';
+    in
+    fetchFromGitea {
+      inherit domain;
+      owner = "Skollsoft-Public";
+      repo = "Remind";
+      rev = version;
+      hash = "sha256-+5ms52n5W2fmW7YhloB67vI0gF4+q8i1CyciSvY5lg0=";
+      netrcPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
+        cp ${netrc} netrc
+      '';
+    };
 
   propagatedBuildInputs = lib.optionals withGui [
     tclPackages.tcllib
