From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nimble: 0.20.1 -> 0.24.1
Date: Wed, 22 Jul 2026 19:10:08 +0000
Message-ID: <542689.rc3633077430@nixpkgs.nixlore.dev>
In-Reply-To: <542689.rc3632207924@nixpkgs.nixlore.dev>
References: <542689@nixpkgs.nixlore.dev> <542689.rc3632207924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542689#discussion_r3633077430
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nimble/package.nix b/pkgs/by-name/ni/nimble/package.nix
> @@ -1,48 +1,54 @@
> [...]
> +
> +  doCheck = false; # it works on their machine
> +
> +  postInstall =
> +    let
> +      wrapperFlags = lib.concatStringsSep " " (
> +        [ "--suffix PATH : ${lib.makeBinPath [ nim ]}" ]
> +        ++ lib.optionals useSystemNim [

Just to make sure we are on the same page by "breaking change" I didn't mean `useSystemNim` -> `useBundledNim`, I was saying if we don't **enable it by default** (meaning attach at a `--useSystemNim` with `makeWrapper`) it will be in a sense a breaking change from 0.20.0. Since version 0.24.1 is way more aggressive at attempting to use it's own managed nim binaries and I just don't think that is the common or expected behavior when someone is installing `nimble` via `nixpkgs`.

And on top of that it will produce binaries that don't run. Thus why I initially implemented it as an opt-out rather than opt-in.

I also don't want to bother upstream `nim`/`nimble` when suddenly `nimble build` produces a non-working binary because a `nixos` user didn't include `--useSystemNim`.
