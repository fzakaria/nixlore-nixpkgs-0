From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] tclPackages.tcllib: use tclRequiresCheck
Date: Mon, 16 Mar 2026 17:22:47 +0000
Message-ID: <500462.patch.b748eac9991f@nixpkgs.nixlore.dev>
In-Reply-To: <500462@nixpkgs.nixlore.dev>
References: <500462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500462/commits/b748eac9991f87504a072942e300b7a9274d9866
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tcl-modules/by-name/tc/tcllib/package.nix            | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/tcl-modules/by-name/tc/tcllib/package.nix b/pkgs/development/tcl-modules/by-name/tc/tcllib/package.nix
index 33ca7b53001b..1d57dc6ec0c2 100644
--- a/pkgs/development/tcl-modules/by-name/tc/tcllib/package.nix
+++ b/pkgs/development/tcl-modules/by-name/tc/tcllib/package.nix
@@ -19,6 +19,15 @@ mkTclDerivation rec {
 
   buildFlags = [ "all" ] ++ lib.optional withCritcl "critcl";
 
+  # Tcllib contains a huge amount of Tcl packages:
+  # https://core.tcl-lang.org/tcllib/doc/trunk/embedded/md/toc.md
+  # We sample a small amount of popular ones.
+  tclRequiresCheck = [
+    "struct::graph"
+    "doctools"
+    "json"
+  ];
+
   meta = {
     homepage = "https://core.tcl-lang.org/tcllib/";
     description = "Tcl-only library of standard routines for Tcl";
