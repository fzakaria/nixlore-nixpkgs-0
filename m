From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Wed, 21 Oct 2026 05:05:37 +0000
Message-ID: <547171.rc4333225651@nixpkgs.nixlore.dev>
In-Reply-To: <547171.r5595184723@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.r5595184723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r4333225651
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/secrets/example/basic-config/default.nix b/nixos/modules/security/secrets/example/basic-config/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +    # NOTE: do *not* do this with real keys!!! This will copy the keys to the
> +    # world-readable Nix store (for flake users, that is), which is most
> +    # probably not what you want!
> +    #
> +    # We're only doing it this way in order to keep the example portable
> +    # (absolute paths would break it on other people's machines!).
> +    settings.store.age.identity.host = toString ../common/key-host.txt;

Paths to the local filesystem should not be put into nix options. This becomes important as soon as the repo is used by more than one admin. Different people will use different keys and store them under different locations.

As a rule of thumb, any file path that is not committed to the repo should be set via an environment variable instead of a nix option. Changing this would also make your `do *not* do this` disclaimer unnecessary.

Also, storing important key material in plain text should be discouraged. Better to use ssh public keys in the example. Age supports them natively and they can be password protected.
