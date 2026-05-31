From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gpaste:_45.3_=E2=86=92_45.5?=
Date: Sun, 31 May 2026 20:32:00 +0000
Message-ID: <526489.rc3330888910@nixpkgs.nixlore.dev>
In-Reply-To: <526489.patch.b88091931b9a@nixpkgs.nixlore.dev>
References: <526489@nixpkgs.nixlore.dev> <526489.patch.b88091931b9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526489#discussion_r3330888910
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpaste/package.nix b/pkgs/by-name/gp/gpaste/package.nix
> @@ -13,35 +13,27 @@
> [...]
>      url = "https://www.imagination-land.org/files/gpaste/GPaste-${finalAttrs.version}.tar.xz";
> -    hash = "sha256-UU8pw7bqEwg2Vh7S6GTx8swI/2IhlwjQgkGNZCzoMwc=";
> +    hash = "sha256-B7fzDKkpsNgwij99vZt4D8lzSqqf5kZPNT+FomeMnMA=";
>    };
>  
>    patches = [
> -    ./fix-paths.patch
> +    (replaceVars ./fix-paths.patch {

Unfortunately, the TODO cannot really be fixed. If you use `placeholder "out"`, it will hardcode path in to the patch store derivation in the resulting patch. It is not really possible to put a path to the gpaste derivation, since it would be a cyclic dependency.
