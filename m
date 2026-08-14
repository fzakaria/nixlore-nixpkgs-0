From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Fri, 14 Aug 2026 19:08:27 +0000
Message-ID: <552103.rc3786493152@nixpkgs.nixlore.dev>
In-Reply-To: <552103.rc3786252905@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.rc3786252905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r3786493152
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/provision.nix b/nixos/modules/services/mail/stalwart/provision.nix
> @@ -0,0 +1,219 @@
> [...]
> +      example = {
> +        SystemSettings = {
> +          defaultHostname = "mail.example.com";
> +          defaultDomainId = "#mainDomain";
> +        };
> +      };
> +    };
> +    objects = lib.mkOption {

theres a couple reasons this way is more intuitive:
- merging is a *lot* easier:
  say you have a big config somewhere and separate files that want to tweak a small part of that, with everything being in attr sets like it is here, you can do `services.stalwart.provision.singletons.SystemSettings.defaultHostname = "example.com";`, while doing this with a list of operations is significantly harder
- it saves the user from having to deal with an extra layer of multivariants and dealing with the fields
  would you rather write
  `services.stalwart.provision.singletons.SystemSettings = { ... };` or `services.stalwart.provision.operations = [ { "@type" = "update"; object = "SystemSettings"; value = { ... } } ];`?
  the goal is to make it intuitive to do configuration (while letting advanced users do their thing with `extraPlans`!), rather than *only* providing a thin wrapper around an already clunky api
