From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ddclient: enable strictDeps
Date: Thu, 22 Oct 2026 10:04:21 +0000
Message-ID: <577267.patch.d4ace79d70a4@nixpkgs.nixlore.dev>
In-Reply-To: <577267@nixpkgs.nixlore.dev>
References: <577267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577267/commits/d4ace79d70a4e25d377e5d02f24bd7836d085501
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddclient/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dd/ddclient/package.nix b/pkgs/by-name/dd/ddclient/package.nix
index bb2dfa810ab7..542486acf070 100644
--- a/pkgs/by-name/dd/ddclient/package.nix
+++ b/pkgs/by-name/dd/ddclient/package.nix
@@ -27,13 +27,17 @@ perlPackages.buildPerlPackage rec {
     touch Makefile.PL
   '';
 
-  nativeBuildInputs = [ autoreconfHook ];
+  nativeBuildInputs = [
+    autoreconfHook
+    curl
+  ];
 
   buildInputs = [
-    curl
     myPerl
   ];
 
+  strictDeps = true;
+
   # Prevent ddclient from picking up build time perl which is implicitly added
   # by buildPerlPackage.
   configureFlags = [
