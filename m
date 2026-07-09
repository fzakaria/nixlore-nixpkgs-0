From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vfkit: use lld to avoid trap during linking
Date: Thu, 09 Jul 2026 00:47:12 +0000
Message-ID: <539768.patch.559ebc0633af@nixpkgs.nixlore.dev>
In-Reply-To: <539768@nixpkgs.nixlore.dev>
References: <539768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539768/commits/559ebc0633af55d278e4d7f6730c01d9e6ee27c2
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex gpt-5.5 xhigh
---
 pkgs/by-name/vf/vfkit/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/vf/vfkit/package.nix b/pkgs/by-name/vf/vfkit/package.nix
index 0acbe47ce0cf..dbe208e8b563 100644
--- a/pkgs/by-name/vf/vfkit/package.nix
+++ b/pkgs/by-name/vf/vfkit/package.nix
@@ -5,6 +5,7 @@
   darwin,
   fetchFromGitHub,
   fetchpatch2,
+  llvmPackages,
   nix-update-script,
   testers,
   vfkit,
@@ -33,12 +34,17 @@ buildGoModule rec {
 
   nativeBuildInputs = [
     darwin.sigtool
+    # TODO: Remove this when NixOS/nixpkgs#536365 reaches master.
+    llvmPackages.lld
   ];
 
   buildInputs = [
     apple-sdk_15
   ];
 
+  # TODO: Remove this when NixOS/nixpkgs#536365 reaches master.
+  env.NIX_CFLAGS_LINK = "-fuse-ld=${lib.getExe' llvmPackages.lld "ld64.lld"}";
+
   postFixup = ''
     codesign --entitlements vf.entitlements -f -s - $out/bin/vfkit
   '';
