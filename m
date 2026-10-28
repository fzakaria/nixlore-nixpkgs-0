From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prettier: Add official plugins
Date: Wed, 28 Oct 2026 14:06:55 +0000
Message-ID: <442943.rc4401562942@nixpkgs.nixlore.dev>
In-Reply-To: <442943.patch.9aafec5ca8a4@nixpkgs.nixlore.dev>
References: <442943@nixpkgs.nixlore.dev> <442943.patch.9aafec5ca8a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442943#discussion_r4401562942
X-GitHub-Login: l0b0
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

Shouldn't we be using `substituteInPlace` rather than `sed`? It's a more human-friendly wrapper.
