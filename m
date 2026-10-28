From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prettier: Add official plugins
Date: Wed, 28 Oct 2026 22:00:48 +0000
Message-ID: <442943.rc4406527925@nixpkgs.nixlore.dev>
In-Reply-To: <442943.rc4401562942@nixpkgs.nixlore.dev>
References: <442943@nixpkgs.nixlore.dev> <442943.rc4401562942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442943#discussion_r4406527925
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier/plugins/prettier/plugin-ruby/default.nix b/pkgs/by-name/pr/prettier/plugins/prettier/plugin-ruby/default.nix
> @@ -29,12 +30,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        syntax_tree-haml
> +        syntax_tree-rbs
> +      ];
> +
> +      rubyEnv = ruby_4_0.withPackages (ps: rubyDeps);
> +    in
> +    ''
> +      sed -i '/default: "ruby"/ {

Thanks!

Looks like `substituteStream` is where it does the argument parsing, and it doesn't have an equivalent to `/default: "ruby"/` that `sed` has for restricting find/replace.  So it would end up something like the following?

```nix
    ''
      substituteInPlace \
        ./src/plugin.js \
        --replace-fail \
        'default: "ruby"' \
        'default: "${lib.getExe rubyEnv}"';
    '';
```
