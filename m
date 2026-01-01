From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sandhole: init module
Date: Thu, 01 Jan 2026 22:02:31 +0000
Message-ID: <476020.rc2656634954@nixpkgs.nixlore.dev>
In-Reply-To: <476020.patch.f40bf4bdecb1@nixpkgs.nixlore.dev>
References: <476020@nixpkgs.nixlore.dev> <476020.patch.f40bf4bdecb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476020#discussion_r2656634954
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sandhole.nix b/nixos/modules/services/networking/sandhole.nix
> @@ -0,0 +1,757 @@
> [...]
> +          all unprivileged ports (i.e. >= 1024) will be opened.
> +        '';
> +        example = true;
> +      };
> +
> +      # https://sandhole.com.br/cli.html
> +      settings = {
> +        domain = lib.mkOption {

I would be in favor of removing all these custom field and have the `settings` attribute converted to a free attribute that would ultimately be converted to command line arguments?

e.g.:

```nix
settings = {
  domain = "bar";
  domain-redirect = "foo";
};
```

Would be converted to:

`--domain bar --domain-redirect foo`

WDYT?
