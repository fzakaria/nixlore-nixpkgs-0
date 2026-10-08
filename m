From: "Jacek Galowicz" <jacek@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] obs-studio-plugins.obs-shaderfilter: fix build with OBS 32
Date: Thu, 08 Oct 2026 17:27:34 +0000
Message-ID: <571804.patch.f1bc0a0ba2e2@nixpkgs.nixlore.dev>
In-Reply-To: <571804@nixpkgs.nixlore.dev>
References: <571804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571804/commits/f1bc0a0ba2e24fbab77dbb29f92b753601d38214
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/obs-studio/plugins/obs-shaderfilter.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter.nix b/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter.nix
index bdd327bf2833..7b506b65fbf2 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter.nix
@@ -24,6 +24,8 @@ stdenv.mkDerivation rec {
     qt6.qtbase
   ];
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers -Wno-error=deprecated-declarations";
+
   cmakeFlags = [
     "-DBUILD_OUT_OF_TREE=On"
   ];
