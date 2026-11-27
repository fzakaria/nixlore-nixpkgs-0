From: =?utf-8?q?Viorel-C=C4=83t=C4=83lin_R=C4=83pi=C8=9Beanu?= <rapiteanu.catalin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lutris: add missing FHS dependencies for Snes9x
Date: Fri, 27 Nov 2026 19:04:53 +0000
Message-ID: <594308.patch.c594286b9322@nixpkgs.nixlore.dev>
In-Reply-To: <594308@nixpkgs.nixlore.dev>
References: <594308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594308/commits/c594286b9322aa1bfda0a2b3a0c32b802088c36a
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Snes9x runner uses the GTK frontend (snes9x-gtk), which directly
links against gtkmm3, glibmm, cairomm, libsigc++, gdk-pixbuf, and
portaudio. The FHS environment did not provide these libraries, so the
runner could not start.

Assisted-by: DeepSeek Harness (DeepSeek V4.1 Flash 1017)
---
 pkgs/by-name/lu/lutris/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
index cbb03a0d336a..135309012243 100644
--- a/pkgs/by-name/lu/lutris/package.nix
+++ b/pkgs/by-name/lu/lutris/package.nix
@@ -158,6 +158,12 @@ buildFHSEnv {
       # Snes9x
       libepoxy
       minizip
+      gtkmm3
+      glibmm_2_4
+      cairomm_1_0
+      libsigcxx_2_0
+      gdk-pixbuf
+      portaudio
 
       # Vice
       bison
