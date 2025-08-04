From: "datosh" <datosh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opkssh: init service
Date: Mon, 04 Aug 2025 17:49:47 +0000
Message-ID: <426493.rc2252212447@nixpkgs.nixlore.dev>
In-Reply-To: <426493.rc2247095508@nixpkgs.nixlore.dev>
References: <426493@nixpkgs.nixlore.dev> <426493.rc2247095508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426493#discussion_r2252212447
X-GitHub-Login: datosh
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

I have done two things: 
1. Merge default and example for `providers`, and only use default. Having the superset in default makes sense as it just lists the opions available, the authorized identities have to be set via `authorizations`.
2. Reference the strings from `providers.default`  in `authorizations.example` 

Let me know what you think of the changes!
