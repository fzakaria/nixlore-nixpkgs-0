From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aspellDicts.en-computers: drop
Date: Thu, 24 Sep 2026 10:05:08 +0000
Message-ID: <566464.patch.6eb09bc8c734@nixpkgs.nixlore.dev>
In-Reply-To: <566464@nixpkgs.nixlore.dev>
References: <566464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566464/commits/6eb09bc8c734c840fb079bda16efcd7d37c484b2
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retext/package.nix            |  5 +---
 .../libraries/aspell/dictionaries.nix         | 29 +------------------
 2 files changed, 2 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/re/retext/package.nix b/pkgs/by-name/re/retext/package.nix
index 1bf3d35234bb..f08bc8ed3182 100644
--- a/pkgs/by-name/re/retext/package.nix
+++ b/pkgs/by-name/re/retext/package.nix
@@ -8,10 +8,7 @@
   aspellDicts,
   # Use `lib.collect lib.isDerivation aspellDicts;` to make all dictionaries
   # available.
-  enchantAspellDicts ? with aspellDicts; [
-    en
-    en-computers
-  ],
+  enchantAspellDicts ? with aspellDicts; [ en ],
 }:
 
 python3Packages.buildPythonApplication rec {
diff --git a/pkgs/development/libraries/aspell/dictionaries.nix b/pkgs/development/libraries/aspell/dictionaries.nix
index 800bda26bd7d..6f4130d07e66 100644
--- a/pkgs/development/libraries/aspell/dictionaries.nix
+++ b/pkgs/development/libraries/aspell/dictionaries.nix
@@ -16,7 +16,6 @@
     environment.systemPackages = [
       aspell
       aspellDicts.en
-      aspellDicts.en-computers
       aspellDicts.en-science
     ];
     ~~~~
@@ -26,8 +25,7 @@
 
     ~~~~
     master en_US
-    extra-dicts en-computers.rws
-    add-extra-dicts en_US-science.rws
+    extra-dicts en_US-science.rws
     ~~~~
 
     to `/etc/aspell.conf` or `~/.aspell.conf`.
@@ -1085,31 +1083,6 @@ rec {
 
   ### Jargons
 
-  en-computers = buildTxtDict {
-    shortName = "en-computers";
-    fullName = "English Computer Jargon";
-    version = "0";
-
-    src = fetchurl {
-      url = "https://mrsatterly.com/computer.dic";
-      sha256 = "1vzk7cdvcm9r1c6mgxpabrdcpvghdv9mjmnf6iq5wllcif5nsw2b";
-    };
-
-    langInputs = [ en ];
-
-    buildPhase = ''
-      runHook preBuild
-      cat $src | aspell-affix en-computers --dont-validate-words --lang=en
-      runHook postBuild
-    '';
-    installPhase = "aspell-install en-computers";
-
-    meta = {
-      homepage = "https://mrsatterly.com/spelling.html";
-      license = lib.licenses.wtfpl; # as a comment the source file
-    };
-  };
-
   en-science = buildTxtDict {
     shortName = "en-science";
     fullName = "English Scientific Jargon";
