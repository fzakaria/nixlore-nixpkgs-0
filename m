From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gengetopt: enble strictDeps, structuredAttrs, use --replace-fail
Date: Thu, 26 Nov 2026 09:44:55 +0000
Message-ID: <593519.patch.adeb42e3eae6@nixpkgs.nixlore.dev>
In-Reply-To: <593519@nixpkgs.nixlore.dev>
References: <593519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593519/commits/adeb42e3eae665928ffa558846efe37c35f1f9c7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gengetopt/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ge/gengetopt/package.nix b/pkgs/by-name/ge/gengetopt/package.nix
index c8c2fd52839b..ff0043fc47de 100644
--- a/pkgs/by-name/ge/gengetopt/package.nix
+++ b/pkgs/by-name/ge/gengetopt/package.nix
@@ -29,9 +29,11 @@ stdenv.mkDerivation (finalAttrs: {
     help2man
   ];
 
+  strictDeps = true;
+
   #Fix, see #28255
   postPatch = ''
-    substituteInPlace configure --replace \
+    substituteInPlace configure --replace-fail \
       'set -o posix' \
       'set +o posix'
   '';
@@ -40,6 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
     CXXFLAGS = "-std=c++14";
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Command-line option parser generator";
     mainProgram = "gengetopt";
