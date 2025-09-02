From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tpm-tools: fix libopencryptoki.so
Date: Tue, 02 Sep 2025 04:51:03 +0000
Message-ID: <439418.patch.3410cc904208@nixpkgs.nixlore.dev>
In-Reply-To: <439418@nixpkgs.nixlore.dev>
References: <439418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439418/commits/3410cc904208b79b12cc77a165c41e69f9fbfa3c
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tpm-tools/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tp/tpm-tools/package.nix b/pkgs/by-name/tp/tpm-tools/package.nix
index 4fa309f49244..666ad64a6a5f 100644
--- a/pkgs/by-name/tp/tpm-tools/package.nix
+++ b/pkgs/by-name/tp/tpm-tools/package.nix
@@ -24,6 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
     cp -R po_/* po/
     touch po/Makefile.in.in
     touch m4/Makefile.am
+    substituteInPlace include/tpm_pkcs11.h \
+      --replace-fail "libopencryptoki.so" "${opencryptoki}/lib/opencryptoki/libopencryptoki.so"
   '';
 
   nativeBuildInputs = [
