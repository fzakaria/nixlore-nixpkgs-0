From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opkssh: init service
Date: Fri, 01 Aug 2025 06:35:59 +0000
Message-ID: <426493.rc2247095508@nixpkgs.nixlore.dev>
In-Reply-To: <426493.patch.5d653c251fcd@nixpkgs.nixlore.dev>
References: <426493@nixpkgs.nixlore.dev> <426493.patch.5d653c251fcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426493#discussion_r2247095508
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/opkssh/opkssh.nix b/nixos/modules/services/networking/opkssh/opkssh.nix
> @@ -0,0 +1,171 @@
> [...]
> +      default = [ ];
> +      description = "User authorization mappings";
> +      example = literalExpression ''
> +        [
> +          {
> +            user = "github";
> +            principal = "example@gmail.com";
> +            issuer = "https://accounts.google.com";

might be good to have an example which leverages the power of nix 🚀 

```nix
{
  user = "something";
  principal = "other-example@gmail.com";
  issuer = config.services.opkssh.authorizations.google.issuer;
}
```

or even

```nix
{
  user = "something";
  principal = "other-example@gmail.com";
  inherit (config.services.opkssh.authorizations.google) issuer;
}
```

This would mean if you change the issuer in your `google` authorizer this also gets updated, the two are tied rather than remembering to keep strings synced
