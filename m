From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ueberzug: error: OS unsupported while attempting a build
Date: Wed, 27 Aug 2025 00:25:31 +0000
Message-ID: <436876.c3226251795@nixpkgs.nixlore.dev>
In-Reply-To: <436876@nixpkgs.nixlore.dev>
References: <436876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436876#issuecomment-3226251795
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`x11Support` should probably be disabled in neofetch for Darwin (since ueberzug only builds for Linux):

```
diff --git a/pkgs/by-name/ne/neofetch/package.nix b/pkgs/by-name/ne/neofetch/package.nix
index f4ba8f9ec05c..dd3afc2bf588 100644
--- a/pkgs/by-name/ne/neofetch/package.nix
+++ b/pkgs/by-name/ne/neofetch/package.nix
@@ -5,7 +5,7 @@
   bash,
   makeWrapper,
   pciutils,
-  x11Support ? !stdenvNoCC.hostPlatform.isOpenBSD,
+  x11Support ? !(stdenvNoCC.hostPlatform.isOpenBSD || stdenvNoCC.hostPlatform.isDarwin),
   ueberzug,
   fetchpatch,
 }:
```

Or maybe this should change to `x11Support ? stdenvNoCC.hostPlatform.isLinux`?
