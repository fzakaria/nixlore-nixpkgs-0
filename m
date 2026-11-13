From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edk2: de-vendor brotli
Date: Fri, 13 Nov 2026 14:22:17 +0000
Message-ID: <587700.patch.2734359cc651@nixpkgs.nixlore.dev>
In-Reply-To: <587700@nixpkgs.nixlore.dev>
References: <587700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587700/commits/2734359cc65113c6e0b3dd7f6b44725ea03a0d04
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edk2/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/ed/edk2/package.nix b/pkgs/by-name/ed/edk2/package.nix
index 307fea19b932..cbfe3428390e 100644
--- a/pkgs/by-name/ed/edk2/package.nix
+++ b/pkgs/by-name/ed/edk2/package.nix
@@ -86,6 +86,19 @@ stdenv.mkDerivation (finalAttrs: {
       ]}
       )
 
+      # de-vendor brotli
+      local -r path=BaseTools/Source/C/BrotliCompress/brotli
+      rm -r $path
+      cp -r ${buildPackages.brotli.src} $path
+      chmod -R u+w $path
+
+      ${lib.concatMapStringsSep "\n" (
+        patch: "patch -p1 -d $path < ${patch}"
+      ) buildPackages.brotli.patches}
+
+      rm -r MdeModulePkg/Library/BrotliCustomDecompressLib/brotli
+      cp -r $path MdeModulePkg/Library/BrotliCustomDecompressLib/brotli
+
       # enable compilation using Clang
       # https://bugzilla.tianocore.org/show_bug.cgi?id=4620
       substituteInPlace BaseTools/Conf/tools_def.template --replace-fail \
