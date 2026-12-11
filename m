From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] gen-oath-safe: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:44:45 +0000
Message-ID: <600711.patch.4126d5f0d367@nixpkgs.nixlore.dev>
In-Reply-To: <600711@nixpkgs.nixlore.dev>
References: <600711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600711/commits/4126d5f0d367a3ac77acb4f7f7c4099a6afc8c73
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gen-oath-safe/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ge/gen-oath-safe/package.nix b/pkgs/by-name/ge/gen-oath-safe/package.nix
index a3ad53cebc06..2b770a8363ce 100644
--- a/pkgs/by-name/ge/gen-oath-safe/package.nix
+++ b/pkgs/by-name/ge/gen-oath-safe/package.nix
@@ -1,4 +1,5 @@
 {
+  bashNonInteractive,
   coreutils,
   fetchFromSourcehut,
   file,
@@ -22,8 +23,14 @@ stdenv.mkDerivation (finalAttrs: {
     tag = finalAttrs.version;
     hash = "sha256-t/kh8pNPXvhXhZWJlFuH9aA9n5xUw+EsiJYe+ST4JKQ=";
   };
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  # Shebang of gen-oath-safe
+  buildInputs = [ bashNonInteractive ];
+
   dontBuild = true;
 
   installPhase =
