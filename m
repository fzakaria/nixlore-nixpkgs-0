From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] doc: apply styleguide to the JavaScript languages-frameworks section
Date: Tue, 21 Jul 2026 09:14:12 +0000
Message-ID: <543682.rc3620870632@nixpkgs.nixlore.dev>
In-Reply-To: <543682.patch.4cdded4d02b8@nixpkgs.nixlore.dev>
References: <543682@nixpkgs.nixlore.dev> <543682.patch.4cdded4d02b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543682#discussion_r3620870632
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -70,36 +96,31 @@ Exceptions to this rule are:
> [...]
> +### Reuse the `node_modules` derivation {#javascript-using-node_modules}
>  
> -Each tool has an abstraction to just build the node_modules (dependencies) directory.
> -You can always use the `stdenv.mkDerivation` with the node_modules to build the package (symlink the node_modules directory and then use the package build command).
> -The node_modules abstraction can be also used to build some web framework frontends.
> -For an example of this see how [plausible](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/pl/plausible/package.nix) is built.
> -Then when building the frontend you can just symlink the node_modules directory.
> +Each tool exposes a way to build the `node_modules` directory as a separate derivation. Symlink that derivation into `stdenv.mkDerivation` to build a package (or a web frontend) against the pinned dependencies. See [plausible](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/pl/plausible/package.nix) for an example.

Split sentence. The first part is more important than the later. 
People may also want to use the derivation for other things
