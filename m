From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.transformers-rb: init at 0.1.7
Date: Thu, 02 Apr 2026 21:22:11 +0000
Message-ID: <505779.rc3030441736@nixpkgs.nixlore.dev>
In-Reply-To: <505779.patch.a937915ccb45@nixpkgs.nixlore.dev>
References: <505779@nixpkgs.nixlore.dev> <505779.patch.a937915ccb45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505779#discussion_r3030441736
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -1125,6 +1160,46 @@ in
> [...]
> +
> +  torch-rb = attrs: {
> +    buildFlags = [ "--with-torch-dir=${libtorch-bin}" ];
> +    nativeBuildInputs = (attrs.nativeBuildInputs or [ ]) ++ [
> +      (libtorch-bin.dev)
> +    ];
> +    env = {
> +      CPLUS_INCLUDE_PATH = "${libtorch-bin.dev}/include:${libtorch-bin.dev}/include/torch/csrc/api/include/:${attrs.ruby.gemPath}/gems/rice-4.7.1/include";

In Nixpkgs, we usually use [`NIX_CFLAGS_COMPILE`](https://github.com/NixOS/nixpkgs/blob/292ff1e6e4f24937ef595d25848be27214b649bf/doc/stdenv/stdenv.chapter.md#cc-wrapper-and-hook-cc-wrapper) for finding headers:

```suggestion
      NIX_CFLAGS_COMPILE = toString [
        "-I${libtorch-bin.dev}/include"
        "-I${libtorch-bin.dev}/include/torch/csrc/api/include"
        "-I${attrs.ruby.gemPath}/gems/rice-4.7.1/include"
      ];
```
