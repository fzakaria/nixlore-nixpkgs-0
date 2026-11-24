From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.gendarme: init at 0.6; init encoders
Date: Tue, 24 Nov 2026 17:33:44 +0000
Message-ID: <484748.rc4684010530@nixpkgs.nixlore.dev>
In-Reply-To: <484748.rc4683964593@nixpkgs.nixlore.dev>
References: <484748@nixpkgs.nixlore.dev> <484748.rc4683964593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484748#discussion_r4684010530
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/gendarme/encoders/to-ml/default.nix b/pkgs/development/ocaml-modules/gendarme/encoders/to-ml/default.nix
> @@ -0,0 +1,15 @@
> [...]
> +mkGendarmeEncoder {
> +  propagatedBuildInputs = [
> +    ppx_marshal_ext
> +    toml
> +  ];
> +
> +  meta.description = "Marshal OCaml data structures to TOML using toml";
> +}

Thanks for noticing. I mistakingly added these because I thought they were part of 0.6 (because my local checkout was [unstable](https://github.com/bensmrs/gendarme/commit/9c9940c0024629f54256eb0618bc27a82f52ec03)), then I was confused when it didn't find `ocaml-otoml` when I was building `ppx_marshal`. When I realized this, I removed the new encoders, but I forgot these files.
