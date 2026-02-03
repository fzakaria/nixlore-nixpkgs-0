From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scala_{2_12,2_13}: set pname
Date: Tue, 03 Feb 2026 22:14:05 +0000
Message-ID: <486709.patch.2b427aa39c4f@nixpkgs.nixlore.dev>
In-Reply-To: <486709@nixpkgs.nixlore.dev>
References: <486709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486709/commits/2b427aa39c4f77843031e9328b3699f24a315040
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/scala/2.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/scala/2.x.nix b/pkgs/development/compilers/scala/2.x.nix
index eaf5ef0e0f31..5497b1909093 100644
--- a/pkgs/development/compilers/scala/2.x.nix
+++ b/pkgs/development/compilers/scala/2.x.nix
@@ -37,7 +37,7 @@ with versionMap.${majorVersion};
 stdenv.mkDerivation rec {
   inherit version;
 
-  name = "scala-${version}";
+  pname = "scala";
 
   src = fetchurl {
     inherit hash;
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
     mv * $out
     # put docs in correct subdirectory
     mkdir -p $out/share/doc
-    mv $out/doc $out/share/doc/${name}
+    mv $out/doc $out/share/doc/${pname}-${version}
     mv $out/man $out/share/man
     for p in $(ls $out/bin/) ; do
         wrapProgram $out/bin/$p \
