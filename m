From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kresd, nixos/knot-resolver: fix assertion format
Date: Sat, 06 Dec 2025 08:27:41 +0000
Message-ID: <468361.rc2594656962@nixpkgs.nixlore.dev>
In-Reply-To: <468361.patch.09aa6e1f3b2b@nixpkgs.nixlore.dev>
References: <468361@nixpkgs.nixlore.dev> <468361.patch.09aa6e1f3b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468361#discussion_r2594656962
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/knot-resolver.nix b/nixos/modules/services/networking/knot-resolver.nix
> @@ -112,8 +112,15 @@ in
> [...]
> -    assertions = lib.optionals (lib.versions.major cfg.package.version == 5) [
> -      "services.knot-resolver only works with knot-resolver 6 or later. Please use services.kresd for knot-resolver 5."
> +
> +    assertions = [
> +      {
> +        assertion = lib.versionAtLeast cfg.package.version "6.0.0";
> +        message = ''
> +          services.kresd only works with knot-resolver 6 or later.

```suggestion
          services.knot-resolver only works with knot-resolver 6 or later.
```
