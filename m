From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] w3m: enable structuredAttrs, use --replace-fail
Date: Fri, 20 Nov 2026 18:43:45 +0000
Message-ID: <590957.patch.c8ef12fe017c@nixpkgs.nixlore.dev>
In-Reply-To: <590957@nixpkgs.nixlore.dev>
References: <590957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590957/commits/c8ef12fe017cde7fcabef20182f6e5f43a79ff69
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/w3/w3m/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/w3/w3m/package.nix b/pkgs/by-name/w3/w3m/package.nix
index 6e1bfc674fb9..950e62a4e4cd 100644
--- a/pkgs/by-name/w3/w3m/package.nix
+++ b/pkgs/by-name/w3/w3m/package.nix
@@ -117,8 +117,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional (graphicsSupport && !x11Support) "--without-x";
 
   preConfigure = ''
-    substituteInPlace ./configure --replace "/lib /usr/lib /usr/local/lib /usr/ucblib /usr/ccslib /usr/ccs/lib /lib64 /usr/lib64" /no-such-path
-    substituteInPlace ./configure --replace /usr /no-such-path
+    substituteInPlace ./configure --replace-fail "/lib /usr/lib /usr/local/lib /usr/ucblib /usr/ccslib /usr/ccs/lib /lib64 /usr/lib64" /no-such-path
+    substituteInPlace ./configure --replace-fail /usr /no-such-path
   '';
 
   outputs = [
@@ -134,6 +134,8 @@ stdenv.mkDerivation (finalAttrs: {
     command = "w3m -version";
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://git.sr.ht/~rkta/w3m";
     changelog = "https://git.sr.ht/~rkta/w3m/tree/v${finalAttrs.version}/item/NEWS";
