From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] dynamic-colors: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:20:42 +0000
Message-ID: <600698.patch.9800720be45a@nixpkgs.nixlore.dev>
In-Reply-To: <600698@nixpkgs.nixlore.dev>
References: <600698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600698/commits/9800720be45a79e6c9a567d07aac9eb01901bed2
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dy/dynamic-colors/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/dy/dynamic-colors/package.nix b/pkgs/by-name/dy/dynamic-colors/package.nix
index 7613f54bd019..071d26fe3c04 100644
--- a/pkgs/by-name/dy/dynamic-colors/package.nix
+++ b/pkgs/by-name/dy/dynamic-colors/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -15,6 +16,12 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-jSdwq9WwYZP8MK6z7zJa0q93xfanr6iuvAt8YQkQxxE=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebang of bin/dynamic-colors
+  buildInputs = [ bashNonInteractive ];
+
   env.PREFIX = placeholder "out";
 
   postPatch = ''
