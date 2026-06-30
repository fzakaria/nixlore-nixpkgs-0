From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/26] libkrun: fix forced system deps
Date: Tue, 30 Jun 2026 15:52:36 +0000
Message-ID: <537108.patch.040ccba28010@nixpkgs.nixlore.dev>
In-Reply-To: <537108@nixpkgs.nixlore.dev>
References: <537108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537108/commits/040ccba28010c4d7741c662ded0346ab45986570
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libkrun/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libkrun/package.nix b/pkgs/by-name/li/libkrun/package.nix
index c43f9db2fb59..55b4d0cf5163 100644
--- a/pkgs/by-name/li/libkrun/package.nix
+++ b/pkgs/by-name/li/libkrun/package.nix
@@ -6,6 +6,7 @@
   cargo,
   pkg-config,
   glibc,
+  zstd,
   openssl,
   libcap_ng,
   libepoxy,
@@ -90,7 +91,8 @@ stdenv.mkDerivation (finalAttrs: {
     virglrenderer
   ]
   ++ lib.optional withSound pipewire
-  ++ lib.optional (variant == "sev" || variant == "tdx") openssl;
+  ++ lib.optional (variant == "sev" || variant == "tdx") openssl
+  ++ lib.optional stdenv.hostPlatform.isx86_64 zstd;
 
   makeFlags = [
     "PREFIX=${placeholder "out"}"
