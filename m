From: "D7TUN6" <d7tun6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zynaddsubfx: fix build
Date: Wed, 08 Oct 2025 18:06:16 +0000
Message-ID: <450012.patch.a092e7b5913d@nixpkgs.nixlore.dev>
In-Reply-To: <450012@nixpkgs.nixlore.dev>
References: <450012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450012/commits/a092e7b5913d92ab7043eb847fe5317743080530
X-GitHub-Login: D7TUN6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/zynaddsubfx/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/zynaddsubfx/default.nix b/pkgs/applications/audio/zynaddsubfx/default.nix
index 347fd7fcc107..da5abd1baccb 100644
--- a/pkgs/applications/audio/zynaddsubfx/default.nix
+++ b/pkgs/applications/audio/zynaddsubfx/default.nix
@@ -134,6 +134,7 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     "-DGuiModule=${guiModule}"
     "-DZYN_DATADIR=${placeholder "out"}/share/zynaddsubfx"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
   ]
   # OSS library is included in glibc.
   # Must explicitly disable if support is not wanted.
