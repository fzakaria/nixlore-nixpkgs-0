From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rigel-engine: fix build with cmake 4
Date: Tue, 07 Oct 2025 23:07:53 +0000
Message-ID: <449698.patch.46215c476075@nixpkgs.nixlore.dev>
In-Reply-To: <449698@nixpkgs.nixlore.dev>
References: <449698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449698/commits/46215c476075ed9245841cd23eb68483640fb966
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rigel-engine/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ri/rigel-engine/package.nix b/pkgs/by-name/ri/rigel-engine/package.nix
index cd753f95fcd2..7bf08c4574e3 100644
--- a/pkgs/by-name/ri/rigel-engine/package.nix
+++ b/pkgs/by-name/ri/rigel-engine/package.nix
@@ -33,6 +33,7 @@ stdenv.mkDerivation {
 
   cmakeFlags = [
     "-Wno-dev"
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")
   ]
   ++ lib.optional buildOpenGLES "-DUSE_GL_ES=ON";
 
