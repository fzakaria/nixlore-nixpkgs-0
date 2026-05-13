From: "Noah Friedman" <speelbarrow@speely.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fritzing: fix ngspice path on darwin
Date: Wed, 13 May 2026 17:49:05 +0000
Message-ID: <519866.patch.469aac9ecceb@nixpkgs.nixlore.dev>
In-Reply-To: <519866@nixpkgs.nixlore.dev>
References: <519866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519866/commits/469aac9eccebc1c878eaf9cc1b5b12528cf08727
X-GitHub-Login: speelbarrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/by-name/fr/fritzing/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/fritzing/package.nix b/pkgs/by-name/fr/fritzing/package.nix
index cc14cf9f8898..b59df94f3cfe 100644
--- a/pkgs/by-name/fr/fritzing/package.nix
+++ b/pkgs/by-name/fr/fritzing/package.nix
@@ -87,7 +87,9 @@ stdenv.mkDerivation {
       --replace-fail "6.5.10" "${qt6.qtbase.version}"
 
     substituteInPlace src/simulation/ngspice_simulator.cpp \
-      --replace-fail 'path + "/" + libName' '"${libngspice}/lib/libngspice.so"'
+      --replace-fail 'path + "/" + libName' '"${
+        libngspice + "/lib/libngspice" + stdenv.hostPlatform.extensions.sharedLibrary
+      }"'
 
     mkdir parts
     cp -a ${parts}/* parts/
