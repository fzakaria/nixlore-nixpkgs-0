From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuke-references: replace perl with sed, add tests and documentation
Date: Fri, 14 Aug 2026 08:25:37 +0000
Message-ID: <549486.rc3782213848@nixpkgs.nixlore.dev>
In-Reply-To: <549486.patch.e6356e1c28f6@nixpkgs.nixlore.dev>
References: <549486@nixpkgs.nixlore.dev> <549486.patch.e6356e1c28f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549486#discussion_r3782213848
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
> @@ -103,3 +103,45 @@ replaceVarsWith {
>  
>  This will make the resulting file executable, put it in `bin/say-goodbye` and set `meta` attributes respectively.
>  :::
> +
> +## `pkgs.nukeReferences` {#pkgs-nukereferences}
> +
> +`pkgs.nukeReferences` provides the `nuke-refs` program, which replaces references to the Nix store in the given files with a non-existent path (`/nix/store/eeee...`).

The introduction is a bit too long for my taste. Cut the explanation/intro down to just one line & sentence. Purely describe what the function does and then go straight to the example.

If you need explanation; Place it after the example:

It seems unintuitive to start without explanation. I want to encourage this:
If you feel like important things deserve explanation add it **after** the example.

````suggestion
`nuke-refs` removes Nix store paths from a file.

::: {.example #ex-pkgs-nuke-references}
# Usage of `pkgs.nukeReferences`
```

```nix
{
  stdenv,
  nukeReferences,
  libbar,
}:
stdenv.mkDerivation {
  pname = "foo";
  version = "1.0";
  src = ./src;

  nativeBuildInputs = [ nukeReferences ];
  buildInputs = [ libbar ];

  postFixup = ''
    nuke-refs -e ${libbar} "$out/lib/foo.so"
  '';
}
```

... Further explanation and notes about the example

:::

### Inputs {#pkgs-nukereferences-inputs}

See doc/readme.md how to document function inputs

````

If you go straight to the example it shows the `nuke-refs` program and how to use it. So you don't have to explain it exists. You might only need to explain if further binaries exist that you did not show in the example. The reader can see that the binary exists; so explaining that it does exists  is doing double work: `nuke-refs -e ${libbar} "$out/lib/foo.so"` 

Also: `/nix/store/eeee...` is imprecise. Show a real example of what happens **after** the code example.

(For example `/nix/store/lxra5fkapsdbdjqi6wa205s7vmqh1vxb-hello-2.12.3/bin/hello -> /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-hello-2.12.3/bin/hello`)
