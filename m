From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux-pam: fix platform checks for audit/logind
Date: Thu, 28 Aug 2025 08:48:26 +0000
Message-ID: <432924.c3232559996@nixpkgs.nixlore.dev>
In-Reply-To: <432924@nixpkgs.nixlore.dev>
References: <432924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432924#issuecomment-3232559996
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
index 1f2a43e18275..d72d92e4e256 100644
--- a/pkgs/by-name/ut/util-linux/package.nix
+++ b/pkgs/by-name/ut/util-linux/package.nix
@@ -17,7 +17,8 @@
   cryptsetup,
   ncursesSupport ? true,
   ncurses,
-  pamSupport ? lib.meta.availableOn stdenv.hostPlatform pam,
+  # pam support in buildPackages is unnecessary and breaks on some target arches, such as FreeBSD
+  pamSupport ? stdenv.targetPlatform == stdenv.hostPlatform && lib.meta.availableOn stdenv.hostPlatform pam,
   pam,
   systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
   systemd,
@@ -29,7 +30,7 @@
   writeSupport ? stdenv.hostPlatform.isLinux,
   shadowSupport ? stdenv.hostPlatform.isLinux,
   # Doesn't build on Darwin, only makes sense on systems which have pam
-  withLastlog ? !stdenv.hostPlatform.isDarwin && lib.meta.availableOn stdenv.hostPlatform pam,
+  withLastlog ? !stdenv.hostPlatform.isDarwin && pamSupport,
   gitUpdater,
   nixosTests,
 }:

```

One way to fix this is this patch to disable pam support in `buildPackages`, but i am not sure this is probably not the correct fix...
