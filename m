From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ikiwiki: remove monotone support
Date: Sat, 25 Jul 2026 13:33:17 +0000
Message-ID: <545610.patch.e73de0b0db42@nixpkgs.nixlore.dev>
In-Reply-To: <545610@nixpkgs.nixlore.dev>
References: <545610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545610/commits/e73de0b0db428436cd306f3552226f0d83d8b774
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ikiwiki/default.nix | 4 ----
 pkgs/top-level/all-packages.nix            | 1 -
 2 files changed, 5 deletions(-)

diff --git a/pkgs/applications/misc/ikiwiki/default.nix b/pkgs/applications/misc/ikiwiki/default.nix
index 873074ca711a..bd4a986d3500 100644
--- a/pkgs/applications/misc/ikiwiki/default.nix
+++ b/pkgs/applications/misc/ikiwiki/default.nix
@@ -14,8 +14,6 @@
   docutilsSupport ? false,
   python3,
   docutils,
-  monotoneSupport ? false,
-  monotone,
   bazaarSupport ? false,
   breezy,
   cvsSupport ? false,
@@ -71,7 +69,6 @@ stdenv.mkDerivation rec {
     docutils
   ]
   ++ lib.optionals gitSupport [ git ]
-  ++ lib.optionals monotoneSupport [ monotone ]
   ++ lib.optionals bazaarSupport [ breezy ]
   ++ lib.optionals cvsSupport [
     cvs
@@ -116,7 +113,6 @@ stdenv.mkDerivation rec {
     for a in "$out/bin/"*; do
       wrapProgram $a --suffix PERL5LIB : $PERL5LIB --prefix PATH : ${perlPackages.perl}/bin:$out/bin \
       ${lib.optionalString gitSupport "--prefix PATH : ${git}/bin "} \
-      ${lib.optionalString monotoneSupport "--prefix PATH : ${monotone}/bin "} \
       ${lib.optionalString bazaarSupport "--prefix PATH : ${breezy}/bin "} \
       ${lib.optionalString cvsSupport "--prefix PATH : ${cvs}/bin "} \
       ${lib.optionalString cvsSupport "--prefix PATH : ${cvsps}/bin "} \
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fbec0e3db462..52e2b978bf71 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8875,7 +8875,6 @@ with pkgs;
     docutilsSupport = true;
     gitSupport = true;
     mercurialSupport = true;
-    monotoneSupport = true;
     subversionSupport = true;
   };
 
