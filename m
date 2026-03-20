From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] poco: add passthru.updateScript
Date: Fri, 20 Mar 2026 16:28:42 +0000
Message-ID: <501671.patch.eb37af69ab43@nixpkgs.nixlore.dev>
In-Reply-To: <501671@nixpkgs.nixlore.dev>
References: <501671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501671/commits/eb37af69ab439eb3e27ad2638198c51897c9757b
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poco/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/po/poco/package.nix b/pkgs/by-name/po/poco/package.nix
index 9475a681a1d0..9183abea2921 100644
--- a/pkgs/by-name/po/poco/package.nix
+++ b/pkgs/by-name/po/poco/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   cmake,
+  nix-update-script,
   pkg-config,
   zlib,
   pcre2,
@@ -109,6 +110,10 @@ stdenv.mkDerivation rec {
     done
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=poco-(.*)-release" ];
+  };
+
   meta = {
     homepage = "https://pocoproject.org/";
     description = "Cross-platform C++ libraries with a network/internet focus";
