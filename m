From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joshuto: fix build
Date: Thu, 19 Nov 2026 08:08:50 +0000
Message-ID: <585976.rc4625930462@nixpkgs.nixlore.dev>
In-Reply-To: <585976.patch.4a202c1625f1@nixpkgs.nixlore.dev>
References: <585976@nixpkgs.nixlore.dev> <585976.patch.4a202c1625f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585976#discussion_r4625930462
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/joshuto/package.nix b/pkgs/by-name/jo/joshuto/package.nix
> @@ -21,6 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> +  # Opt out of forced system libs: libgit2-sys 0.16 (via shadow-rs) needs libgit2 1.7,
> +  # nixpkgs has 1.9. TODO: remove on next release, upstream already bumped libgit2-sys.
> +  dontCargoUseSystemLibs = true;

One option to make this harder to forget:
```suggestion
  # Opt out of forced system libs: libgit2-sys 0.16 (via shadow-rs) needs libgit2 1.7,
  # nixpkgs has 1.9. TODO: remove on next release, upstream already bumped libgit2-sys.
  dontCargoUseSystemLibs = !(lib.versionAtLeast finalAttrs.version "0.9.10");
```
This will switch it to false starting next version, breaking the build again until libgit2 is added properly.
