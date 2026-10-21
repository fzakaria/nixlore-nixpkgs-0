From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Wed, 21 Oct 2026 05:08:09 +0000
Message-ID: <547171.rc4333238481@nixpkgs.nixlore.dev>
In-Reply-To: <547171.r5595184723@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.r5595184723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r4333238481
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/secrets/example/basic-config/default.nix b/nixos/modules/security/secrets/example/basic-config/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  ];
> +
> +  secrets = {
> +    backends.defaults.store = "plain";
> +    backends.defaults.prompt = "simple";
> +
> +    settings.store.age.publicKeys = [
> +      "age13ar5t7vvsssmckjhjtngy3p5y0v4k896ecjrxveql9ysu8gxhe9sdar3k3" # Host

Best to use ssh public keys here instead. Most people already have ssh keys, age supports them natively and ssh key material is password protected most often. This is much better than storing raw key material on disk which is what the native age key generator does by default.
