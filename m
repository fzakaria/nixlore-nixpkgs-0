From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nimble: 0.20.1 -> 0.24.1
Date: Wed, 22 Jul 2026 17:54:26 +0000
Message-ID: <542689.rc3632552075@nixpkgs.nixlore.dev>
In-Reply-To: <542689.rc3632207924@nixpkgs.nixlore.dev>
References: <542689@nixpkgs.nixlore.dev> <542689.rc3632207924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542689#discussion_r3632552075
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


> I know nim itself calls it "system" nim but it seems a bit confusing as that would imply a global nim. Maybe the flag can be useBundledNim

I thought it was better to match the semantics of the flag it was using in the first place. It made sense to me as the "system" in this context is specifically the nixpkgs rev/channel associated with the running `nimble` not necessarily a globally installed nim, but if you think `useBundledNim` is better, that's fine with me!

> false by default

This will be a breaking change from how nimble 0.20.0 was working on nixos. FWIW I'm concerned about the complications introduced by users installing `nimble` via `nixpkgs` and running `nimble build` only to find their compiled binary is missing access to some system libraries (openssl for example).

Without specifying `--useSystemNim`, `nimble` will (when encountering a lock file + version mismatch) attempt to use a pre-compiled release bundle or compile on demand a version of `nim` which will be missing the necessary patches for dll loading on nixos.
