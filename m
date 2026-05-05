From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glpaper: fix build with gcc15
Date: Tue, 05 May 2026 08:41:05 +0000
Message-ID: <516787.patch.1083cfa0b13e@nixpkgs.nixlore.dev>
In-Reply-To: <516787@nixpkgs.nixlore.dev>
References: <516787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516787/commits/1083cfa0b13e64fdc599a1063456ee48f4153fae
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glpaper/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gl/glpaper/package.nix b/pkgs/by-name/gl/glpaper/package.nix
index ac620e38788b..144654c14ce1 100644
--- a/pkgs/by-name/gl/glpaper/package.nix
+++ b/pkgs/by-name/gl/glpaper/package.nix
@@ -22,6 +22,9 @@ stdenv.mkDerivation {
     sha256 = "sha256-zgvnWqsw243jZ9e6fG6L0hDfRRHwzmIdsxwnnWhimu0=";
   };
 
+  # nop() is used as a typed Wayland callback stub, which GCC 15 rejects as an error.
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
   nativeBuildInputs = [
     meson
     ninja
