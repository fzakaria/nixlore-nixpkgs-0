From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqsh: fix build with gcc 15
Date: Fri, 15 May 2026 06:52:56 +0000
Message-ID: <520340.patch.8c1dca712fe9@nixpkgs.nixlore.dev>
In-Reply-To: <520340@nixpkgs.nixlore.dev>
References: <520340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520340/commits/8c1dca712fe9cf1bf59d83eba6a329e8a12d80f4
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqsh/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sq/sqsh/package.nix b/pkgs/by-name/sq/sqsh/package.nix
index f587483d8214..85c7ebe3e58b 100644
--- a/pkgs/by-name/sq/sqsh/package.nix
+++ b/pkgs/by-name/sq/sqsh/package.nix
@@ -28,6 +28,9 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace configure --replace "libct.so" "libct.dylib"
   '';
 
+  # 'bool' used as identifier rejected by gcc 15's C23 default.
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   enableParallelBuilding = true;
 
   buildInputs = [
