From: "rafaelrc7" <contact@rafaelrc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] newlib: Fix i386 libgloss support
Date: Mon, 09 Feb 2026 10:41:15 +0000
Message-ID: <488690.patch.cbb66eac3f4c@nixpkgs.nixlore.dev>
In-Reply-To: <488690@nixpkgs.nixlore.dev>
References: <488690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488690/commits/cbb66eac3f4c0b78b7a0a44e38fbae5eda40dab7
X-GitHub-Login: felix-hedenstrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a0e4ce1e858665ea89d18d6cd42cc03db935de42)
---
 pkgs/by-name/ne/newlib/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ne/newlib/package.nix b/pkgs/by-name/ne/newlib/package.nix
index 1946dac7cbdc..c7b3ccbe8a85 100644
--- a/pkgs/by-name/ne/newlib/package.nix
+++ b/pkgs/by-name/ne/newlib/package.nix
@@ -26,6 +26,11 @@ stdenvNoLibc.mkDerivation (finalAttrs: {
       url = "https://sourceware.org/git/?p=newlib-cygwin.git;a=patch;h=8a8fb570d7c5310a03a34b3dd6f9f8bb35ee9f40";
       hash = "sha256-hWS/X0jf/ZFXIR39NvNDVhkR8F81k9UWpsqDhZFxO5o=";
     })
+    (fetchpatch {
+      name = "0002-newlib-Fix-i386-libgloss-support.patch";
+      url = "https://sourceware.org/git/?p=newlib-cygwin.git;a=patch;h=351842d55ee50fab672818b72f2c6bf3be1772bd;hp=4a1144dc540423b422dbec27eb433bc7dc725ae8";
+      hash = "sha256-GMx9nQKJEnXbA5HFczp3xjrrU94j1oXq4lIjEf0um9Y=";
+    })
   ]
   ++ lib.optionals nanoizeNewlib [
     # https://bugs.gentoo.org/723756
