From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mbrola-voices: set pname and version
Date: Wed, 18 Feb 2026 09:19:40 +0000
Message-ID: <491688.patch.7b842229f4de@nixpkgs.nixlore.dev>
In-Reply-To: <491688@nixpkgs.nixlore.dev>
References: <491688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491688/commits/7b842229f4de834096e0bde9543bd9c60d14481d
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mb/mbrola-voices/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mb/mbrola-voices/package.nix b/pkgs/by-name/mb/mbrola-voices/package.nix
index df4521acd609..e725df57059c 100644
--- a/pkgs/by-name/mb/mbrola-voices/package.nix
+++ b/pkgs/by-name/mb/mbrola-voices/package.nix
@@ -12,8 +12,11 @@ let
     repo = "MBROLA-voices";
     rev = "fe05a0ccef6a941207fd6aaad0b31294a1f93a51";
     hash = "sha256-QBUggnde5iNeCESzxE0btVVTDOxc3Kdk483mdGUXHvA=";
+    inherit pname version meta;
   };
 
+  pname = "mbrola-voices";
+  version = "0-unstable-2020-03-30";
   meta = {
     description = "Speech synthesizer based on the concatenation of diphones (voice files)";
     homepage = "https://github.com/numediart/MBROLA-voices";
@@ -22,12 +25,9 @@ let
 in
 
 if (languages == [ ]) then
-  src // { inherit meta; }
+  src
 else
   stdenv.mkDerivation {
-    pname = "mbrola-voices";
-    version = "0-unstable-2020-03-30";
-
     inherit src;
 
     postPatch = ''
@@ -46,5 +46,5 @@ else
       runHook postInstall
     '';
 
-    inherit meta;
+    inherit pname version meta;
   }
