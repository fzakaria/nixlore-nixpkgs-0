From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbuild: move top level override into package.nix
Date: Tue, 03 Feb 2026 10:38:04 +0000
Message-ID: <485704.rc2758410313@nixpkgs.nixlore.dev>
In-Reply-To: <485704.rc2756793428@nixpkgs.nixlore.dev>
References: <485704@nixpkgs.nixlore.dev> <485704.rc2756793428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485704#discussion_r2758410313
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcbuild/package.nix b/pkgs/by-name/xc/xcbuild/package.nix
> @@ -8,6 +8,8 @@
>    makeBinaryWrapper,
>    ninja,
>    stdenv,
> +  # xcbuild is included in the SDK. Avoid an infinite recursion by using a bootstrap stdenv
> +  stdenv' ? if stdenv.hostPlatform.isDarwin then darwin.bootstrapStdenv else stdenv,

@MattSturgeon This was added to address https://github.com/NixOS/nixpkgs/pull/453948#discussion_r2455738507, more info on this pattern at https://github.com/NixOS/nixpkgs/pull/474456#discussion_r2725951369.

I'm still curious about other people's opinion on it, if we should apply this pattern at more places and in which scenarios, currently these made sense to me:
- conditionally overriding `stdenv` or other dependency that is hard to "patch" -> `?`
- aliasing a package version (e.g. `ffmpeg = ffmpeg_7`) -> `let in`
- enabling/disabling features of a package (e.g. `codec2' = codec2.override { freedvSupport = true; }` -> probably `?` but maybe `let in` is enough?
- extending package sets (e.g. `beamPackages = beam27Packages.extend (self: super: { elixir = elixir_1_18; });` -> probably `let in` but maybe `?`?

> `stdenv'` seems a bit riskier than other `'`-suffix params, but being able to override _is_ still valuable.
> 
> I _could_ envision someone deciding they want to add a `pkgs.stdenv'` at some point. Although I hope it is as unlikely as I think it is 😁

Thankfully `'` at the top-level is rare, the only instance is a function rather than a package:
```console
nix-repl> lib.filter (lib.hasInfix "'") (lib.attrNames pkgs) 
[ "makeScopeWithSplicing'" ]
```

If we want to be extra safe maybe this could be document not adding top-level packages with `'` and/or add a nixpkgs-vet rule, but I don't think we would see new top level `package'`s anyway.
