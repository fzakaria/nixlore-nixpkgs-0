From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vboot-utils: fix cross build
Date: Mon, 19 Oct 2026 22:55:38 +0000
Message-ID: <576156.patch.ed82ce715e67@nixpkgs.nixlore.dev>
In-Reply-To: <576156@nixpkgs.nixlore.dev>
References: <576156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576156/commits/ed82ce715e6718285d358c87a1c3ac34b813abd8
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vb/vboot-utils/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/vb/vboot-utils/package.nix b/pkgs/by-name/vb/vboot-utils/package.nix
index 30db32dba7ad..d94fcea85847 100644
--- a/pkgs/by-name/vb/vboot-utils/package.nix
+++ b/pkgs/by-name/vb/vboot-utils/package.nix
@@ -42,6 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   postPatch = ''
+    substituteInPlace {firmware,host,tests}/Makefile.inc \
+      --replace-fail "ar qcT" '${stdenv.cc.targetPrefix}ar qcT'
     patchShebangs scripts
   '';
 
