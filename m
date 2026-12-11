From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] merecat: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:11:36 +0000
Message-ID: <600691.patch.658b2da6958f@nixpkgs.nixlore.dev>
In-Reply-To: <600691@nixpkgs.nixlore.dev>
References: <600691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600691/commits/658b2da6958f08518f276479dc3f1c6d680c16b7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/merecat/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/me/merecat/package.nix b/pkgs/by-name/me/merecat/package.nix
index 93f62fe0d065..281863f21309 100644
--- a/pkgs/by-name/me/merecat/package.nix
+++ b/pkgs/by-name/me/merecat/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   autoreconfHook,
   pkg-config,
+  bashNonInteractive,
   libconfuse,
   libxcrypt,
   testers,
@@ -23,12 +24,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-oIzOXUnCFqd3HPyKp58r+enRRpaE7f9hqNITtxCCB7I=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of the printenv CGI example
     libconfuse
     libxcrypt
   ];
