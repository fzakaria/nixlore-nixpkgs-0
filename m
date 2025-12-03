From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v4l-utils: enable BPF support in cross builds
Date: Wed, 03 Dec 2025 22:32:24 +0000
Message-ID: <467632.patch.dd7694044310@nixpkgs.nixlore.dev>
In-Reply-To: <467632@nixpkgs.nixlore.dev>
References: <467632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467632/commits/dd7694044310bb25065267502e90c106bb9d5897
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v4/v4l-utils/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/v4/v4l-utils/package.nix b/pkgs/by-name/v4/v4l-utils/package.nix
index 61f7bc3b867e..898ea75eb8bc 100644
--- a/pkgs/by-name/v4/v4l-utils/package.nix
+++ b/pkgs/by-name/v4/v4l-utils/package.nix
@@ -18,8 +18,7 @@
   udevCheckHook,
   withUtils ? true,
   withGUI ? true,
-  # BPF support fail to cross compile, unable to find `linux/lirc.h`
-  withBPF ? stdenv.hostPlatform == stdenv.buildPlatform,
+  withBPF ? true,
   alsa-lib,
   libGLU,
   qt6Packages,
