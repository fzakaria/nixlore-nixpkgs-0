From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-plugins: init at 0.2.3
Date: Sun, 21 Sep 2025 20:58:26 +0000
Message-ID: <443828.c3316258473@nixpkgs.nixlore.dev>
In-Reply-To: <443828@nixpkgs.nixlore.dev>
References: <443828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443828#issuecomment-3316258473
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding yourself to the maintainer-list.nix should be done in a separate commit. See: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer

> This is strange, I tested (and tried again after your message to double-check) on the same code as what you reviewed. The only explanation I can come up with is the following: I already had something matching the hash in my cache because I already built the package in another context (see https://github.com/OCamlPro/owi/blob/a0b11f9463a7f9dc8dd84f15405dd197b8fdc9ba/shell.nix#L6-L21 ). Do you think it can explain why it worked for me? If so, maybe the command in the documentation (`nix-build -A mdbook-tabs`) could be changed so that it does not use the user's cache?

Yeah, having the sources already downloaded with the same hash can be an issue. I'm not sure if there's a command option to force the rebuild. You certainly wouldn't want all your dependencies to be rebuilt. You could change the hash to an empty string to force a rebuild and see if it still downloads correctly and produces the same hash.

> Yes, this is what I was explaining [here](https://github.com/NixOS/nixpkgs/pull/443828#discussion_r2358282138). Unfortunately I am not a Rust developer, I only happen to use this project, thus I do not know how to build only one of them using Cargo (and even less with Nix). Do you know how I could achieve this? It would also seem strange to me to package this as `mdbook-plugins` because it is the name of the upstream repository but there is no crate or executable with this name, and I expect people looking for `mdbook-tabs` or `mdbook-trunk` to be confused if the package is named `mdbook-plugins`.

I don't think people looking for mdbook-tabs should be too confused. You can search for the name of a binary on search.nixos.org and will find the package that contains it. There's a bunch of packages that are collections of a few different tools. I think it might be nice to include both binaries so when someone needs to use mdbook-trunk as well we don't have to go through packaging it again. However, it's up to you.

In case you do decide to package both, we should remove the meta.mainProgram again.

> I found:
> 
> ```nix
>   cargoBuildFlags = [ "--bin" "mdbook-tabs" ];
>   cargoInstallFlags = [ "--bin" "mdbook-tabs" ];
> ```
> 
> Which seems to work as `result/bin` now only contains `mdbook-tabs`. The `mdbook-trunk` executable is not here anymore.
> 
> But as I'm not familiar to Rust or Nix enough, I'm not sure if this is the right way to do it.

Looking through nixpkgs I found a few other packages using `cargoBuildFlags` to select the binary or crate to build, so I think this is the correct approach. I don't see any other packages using `cargoInstallFlags` for this though. Maybe see if it works without that as well.

Also, do you know how perl is being used? `nativeBuildInputs` is for dependencies only used for the build and buildInputs is for dependencies that are also used at runtime. We should try to get this right.
