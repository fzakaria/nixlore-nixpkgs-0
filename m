From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Thu, 06 Aug 2026 20:47:57 +0000
Message-ID: <481112.rc3731802386@nixpkgs.nixlore.dev>
In-Reply-To: <481112.patch.eac3b505ee1f@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev> <481112.patch.eac3b505ee1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#discussion_r3731802386
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grub2/package.nix b/pkgs/by-name/gr/grub2/package.nix
> @@ -103,505 +111,96 @@ assert lib.asserts.assertMsg (
> [...]
> 
>    src = fetchgit {
> -    url = "https://git.savannah.gnu.org/git/grub.git";
> +    url = "https://gitlab.freedesktop.org/gnu-grub/grub.git";
>      tag = "grub-${version}";
> -    hash = "sha256-lathsBb2f7urh8R86ihpTdwo3h1hAHnRiHd5gCLVpBc=";
> +    hash = "sha256-Gkpde5CeJOQ+0p5WGwXZ2P881jxrWkuFw3Fh4lul/so=";
>    };

we should use the official release tarball here. It already includes generated build files, gnulib, and translations, so the separate bootstrap machinery can go.

```diff
-  src = fetchgit { ... };
+  src = fetchurl {
+    url = "mirror://gnu/grub/grub-${version}.tar.xz";
+    hash = "sha256-vI08c1NbiDjYyOJlTXPtxOaujIrNtF1d9dyaFUdEbUM=";
+  };
```
