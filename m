From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libbsd: enable structuredAttrs
Date: Sat, 03 Oct 2026 19:06:10 +0000
Message-ID: <569929.patch.4814d97bf5ad@nixpkgs.nixlore.dev>
In-Reply-To: <569929@nixpkgs.nixlore.dev>
References: <569929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569929/commits/4814d97bf5adb675614f0c53a348f9069960885f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbsd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libbsd/package.nix b/pkgs/by-name/li/libbsd/package.nix
index a8b37e3aa285..d9deb23b871f 100644
--- a/pkgs/by-name/li/libbsd/package.nix
+++ b/pkgs/by-name/li/libbsd/package.nix
@@ -47,6 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
     stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17"
   ) [ "LDFLAGS=-Wl,--undefined-version" ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Common functions found on BSD systems";
     homepage = "https://libbsd.freedesktop.org/";
