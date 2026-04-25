From: "Ingo Blechschmidt" <iblech@speicherleck.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lilo: unbreak
Date: Sat, 25 Apr 2026 23:23:31 +0000
Message-ID: <513515.patch.e349edf3f0f4@nixpkgs.nixlore.dev>
In-Reply-To: <513515@nixpkgs.nixlore.dev>
References: <513515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513515/commits/e349edf3f0f4b3e4328ddfa249d0c7631b5e8e51
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lilo/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lilo/package.nix b/pkgs/by-name/li/lilo/package.nix
index ad0d366b5cda..9e7c74519222 100644
--- a/pkgs/by-name/li/lilo/package.nix
+++ b/pkgs/by-name/li/lilo/package.nix
@@ -21,7 +21,8 @@ stdenv.mkDerivation (finalAttrs: {
   # Workaround build failure on -fno-common toolchains:
   #   ld: identify.o:(.bss+0x0): multiple definition of `identify';
   #     common.o:(.bss+0x160): first defined here
-  env.NIX_CFLAGS_COMPILE = "-fcommon";
+  # Without -std=gnu17, compilation fails with an error on incompatible pointer types
+  env.NIX_CFLAGS_COMPILE = "-fcommon -std=gnu17";
 
   makeFlags = [
     "DESTDIR=${placeholder "out"}"
