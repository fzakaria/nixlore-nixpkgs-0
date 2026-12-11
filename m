From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] mwic: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:26:54 +0000
Message-ID: <600701.patch.48561d67ee40@nixpkgs.nixlore.dev>
In-Reply-To: <600701@nixpkgs.nixlore.dev>
References: <600701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600701/commits/48561d67ee4055a8c3a3f80cbcd8006fbd08cca4
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mw/mwic/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/mw/mwic/package.nix b/pkgs/by-name/mw/mwic/package.nix
index 46a1cfe0efeb..bfbf7ebc7364 100644
--- a/pkgs/by-name/mw/mwic/package.nix
+++ b/pkgs/by-name/mw/mwic/package.nix
@@ -16,7 +16,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [ "PREFIX=\${out}" ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
+    python3Packages.python # Used by make install
     python3Packages.wrapPython
   ];
 
