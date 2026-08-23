From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-commonmark: fix version; enable strictDeps, structuredAttrs
Date: Sun, 23 Aug 2026 02:20:23 +0000
Message-ID: <555587.patch.5ee9f96a9906@nixpkgs.nixlore.dev>
In-Reply-To: <555587@nixpkgs.nixlore.dev>
References: <555587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555587/commits/5ee9f96a990636452aadcbdae8e92c26049ab79d
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-commonmark/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gu/guile-commonmark/package.nix b/pkgs/by-name/gu/guile-commonmark/package.nix
index dc55584004e8..3b7772efdc66 100644
--- a/pkgs/by-name/gu/guile-commonmark/package.nix
+++ b/pkgs/by-name/gu/guile-commonmark/package.nix
@@ -10,7 +10,10 @@
 
 stdenv.mkDerivation {
   pname = "guile-commonmark";
-  version = "unstable-2020-04-30";
+  version = "0.1.2-unstable-2020-04-30";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "OrangeShark";
@@ -21,6 +24,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     autoreconfHook
+    guile
     pkg-config
     texinfo # for makeinfo
   ];
