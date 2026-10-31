From: "WheelsForReals" <WheelsForReals@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] blackmagic-desktop-video: fix startup crash
Date: Sat, 31 Oct 2026 04:20:32 +0000
Message-ID: <581261.patch.bac09b2b28a2@nixpkgs.nixlore.dev>
In-Reply-To: <581261@nixpkgs.nixlore.dev>
References: <581261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581261/commits/bac09b2b28a2558b8f84dbca80445d61e1eecd70
X-GitHub-Login: WheelsForReals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blackmagic-desktop-video/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/blackmagic-desktop-video/package.nix b/pkgs/by-name/bl/blackmagic-desktop-video/package.nix
index f9681707d819..0c07d00fc6f3 100644
--- a/pkgs/by-name/bl/blackmagic-desktop-video/package.nix
+++ b/pkgs/by-name/bl/blackmagic-desktop-video/package.nix
@@ -16,8 +16,11 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "blackmagic-desktop-video";
   version = "16.3";
 
-  buildInputs = [
+  nativeBuildInputs = [
     autoPatchelfHook
+  ];
+
+  buildInputs = [
     libcxx
     libGL
     gcc.cc.lib
