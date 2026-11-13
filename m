From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] log4shib: fix build on darwin
Date: Fri, 13 Nov 2026 15:57:00 +0000
Message-ID: <587738.patch.4170bf8cf34d@nixpkgs.nixlore.dev>
In-Reply-To: <587738@nixpkgs.nixlore.dev>
References: <587738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587738/commits/4170bf8cf34d1f72c964e050ef6260d6eb031840
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/log4shib/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/lo/log4shib/package.nix b/pkgs/by-name/lo/log4shib/package.nix
index f1556a96fd78..4496bfbc8bd3 100644
--- a/pkgs/by-name/lo/log4shib/package.nix
+++ b/pkgs/by-name/lo/log4shib/package.nix
@@ -24,6 +24,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ autoreconfHook ];
 
+  # Broken snprintf probe (missing <stdlib.h>) selects a bundled snprintf clang rejects
+  configureFlags = [ "ac_cv_func_snprintf=yes" ];
+
   passthru.updateScript = gitUpdater { };
 
   meta = {
