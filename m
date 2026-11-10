From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixVersions.git: add sqlite to libexpr for 2.36pre
Date: Tue, 10 Nov 2026 16:26:35 +0000
Message-ID: <586229.patch.383a240f2b11@nixpkgs.nixlore.dev>
In-Reply-To: <586229@nixpkgs.nixlore.dev>
References: <586229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586229/commits/383a240f2b11655e76c9034f9dd26d88774b06e9
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix 2.36pre's libexpr requires sqlite since 2.36pre20260912. This is
the libexpr/package.nix part of the commit below; release-26.05's
nixVersions.git was bumped past that version without it.

(cherry picked from commit 5d781b434fe991022dcaacc0499b06a41816cfbf)
---
 .../package-management/nix/modular/src/libexpr/package.nix      | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/package-management/nix/modular/src/libexpr/package.nix b/pkgs/tools/package-management/nix/modular/src/libexpr/package.nix
index 965dffdf109e..55275a59a286 100644
--- a/pkgs/tools/package-management/nix/modular/src/libexpr/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libexpr/package.nix
@@ -14,6 +14,7 @@
   boehmgc,
   libcpuid,
   nlohmann_json,
+  sqlite,
   toml11,
 
   # Configuration Options
@@ -47,6 +48,7 @@ mkMesonLibrary (finalAttrs: {
   buildInputs = [
     toml11
   ]
+  ++ lib.optional (lib.versionAtLeast version "2.36pre") sqlite
   ++ lib.optional ((lib.versionAtLeast version "2.35pre") && stdenv.hostPlatform.isx86_64) libcpuid;
 
   propagatedBuildInputs = [
