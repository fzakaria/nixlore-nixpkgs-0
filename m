From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] bash-supergenpass: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:11:31 +0000
Message-ID: <600691.patch.ed328944e27b@nixpkgs.nixlore.dev>
In-Reply-To: <600691@nixpkgs.nixlore.dev>
References: <600691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600691/commits/ed328944e27b301d6f623bcab34bcade4596c2a7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bash-supergenpass/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ba/bash-supergenpass/package.nix b/pkgs/by-name/ba/bash-supergenpass/package.nix
index fc4d012132a9..333fd5dcf6bf 100644
--- a/pkgs/by-name/ba/bash-supergenpass/package.nix
+++ b/pkgs/by-name/ba/bash-supergenpass/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   unstableGitUpdater,
   makeWrapper,
   openssl,
@@ -13,8 +14,14 @@ stdenv.mkDerivation {
   pname = "bash-supergenpass";
   version = "0-unstable-2024-03-24";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  # Shebang of supergenpass
+  buildInputs = [ bashNonInteractive ];
+
   src = fetchFromGitHub {
     owner = "lanzz";
     repo = "bash-supergenpass";
