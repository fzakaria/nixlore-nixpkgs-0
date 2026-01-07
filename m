From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-unwrapped: enable strictDeps
Date: Wed, 07 Jan 2026 21:07:15 +0000
Message-ID: <477782.c3720814196@nixpkgs.nixlore.dev>
In-Reply-To: <477782@nixpkgs.nixlore.dev>
References: <477782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477782#issuecomment-3720814196
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > or is a review still running for darwin? I can try building it too otherwise.
> 
> > Could NOT find Libintl (missing: LIBINTL_LIBRARY LIBINTL_INCLUDE_DIR)
> 
> Hmm, in `pkgs/top-level/all-packages.nix`, there's
> 
> ```nix
> # On non-GNU systems we need GNU Gettext for libintl.
> libintl = if stdenv.hostPlatform.libc != "glibc" then gettext else null;
> ```
> 
> `gettext` is a `nativeBuildInput` of `neovim-unwrapped`. I guess with `strictDeps`, it needs to be present in `buildInputs` on Darwin for it to be available in `updateAutotoolsGnuConfigScriptsPhase`? I suppose it's working on Linux because libintl is provided by glibc.

Thanks for researching into it, that seems to match the package i found with `nix-locate` looking for the `dylib`
