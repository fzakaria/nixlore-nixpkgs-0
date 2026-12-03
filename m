From: "WheelsForReals" <WheelsForReals@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] blackmagic-desktop-video: fix startup crash
Date: Thu, 03 Dec 2026 14:37:27 +0000
Message-ID: <597072.patch.17cd7611cf2f@nixpkgs.nixlore.dev>
In-Reply-To: <597072@nixpkgs.nixlore.dev>
References: <597072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597072/commits/17cd7611cf2f094929f5f7de3ae0f3fdfd1d914c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bac09b2b28a2558b8f84dbca80445d61e1eecd70)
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
