From: "Talles Coelho" <talles.hoc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] megasync: fix launch at login
Date: Tue, 22 Sep 2026 00:55:02 +0000
Message-ID: <565685.patch.ab03fac70bca@nixpkgs.nixlore.dev>
In-Reply-To: <565685@nixpkgs.nixlore.dev>
References: <565685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565685/commits/ab03fac70bca1b185c606834ccfced5d2ec03d52
X-GitHub-Login: tallesCoelho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/megasync/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/me/megasync/package.nix b/pkgs/by-name/me/megasync/package.nix
index ebe590af1e0b..a5eaa76737df 100644
--- a/pkgs/by-name/me/megasync/package.nix
+++ b/pkgs/by-name/me/megasync/package.nix
@@ -79,6 +79,9 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace cmake/modules/desktopapp_options.cmake \
       --replace-fail "ENABLE_ISOLATED_GFX ON" "ENABLE_ISOLATED_GFX OFF"
 
+    substituteInPlace src/MEGASync/platform/linux/PlatformImplementation.cpp \
+      --replace-fail "/usr/share/applications/megasync.desktop" "$out/share/applications/megasync.desktop"
+
     for file in $(find src/ -type f \( -iname configure -o -iname \*.sh \) ); do
       substituteInPlace "$file" --replace-warn "/bin/bash" "${stdenv.shell}"
     done
