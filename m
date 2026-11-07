From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stremio: introduce zstd build input to fix build
Date: Sat, 07 Nov 2026 16:30:25 +0000
Message-ID: <584563.patch.a961f5bc8341@nixpkgs.nixlore.dev>
In-Reply-To: <584563@nixpkgs.nixlore.dev>
References: <584563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584563/commits/a961f5bc8341453f9471b468564cea19ac80f9ef
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stremio-service/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/st/stremio-service/package.nix b/pkgs/by-name/st/stremio-service/package.nix
index ee57496be02d..b096f7f72958 100644
--- a/pkgs/by-name/st/stremio-service/package.nix
+++ b/pkgs/by-name/st/stremio-service/package.nix
@@ -11,6 +11,7 @@
   librsvg,
 
   openssl,
+  zstd,
   glib,
   gtk3,
 
@@ -55,6 +56,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     openssl
+    zstd
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     gtk3.dev
