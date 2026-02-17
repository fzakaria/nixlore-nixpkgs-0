From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] reaction: 2.2.1 -> 2.3.0; reaction-plugins: init
Date: Tue, 17 Feb 2026 14:38:06 +0000
Message-ID: <490062.rc2817376889@nixpkgs.nixlore.dev>
In-Reply-To: <490062.patch.43580e433137@nixpkgs.nixlore.dev>
References: <490062@nixpkgs.nixlore.dev> <490062.patch.43580e433137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490062#discussion_r2817376889
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/reaction.nix b/nixos/modules/services/security/reaction.nix
> @@ -157,14 +174,37 @@ in
>              ''
>            );
>  
> +      # pre-configure official plugins when enabled
> +      services.reaction.settings = {
> +        plugins = {
> +          ipset = lib.mkIf cfg.plugins.ipset.enable {
> +            path = "${config.services.reaction.package.plugins.reaction-plugin-ipset}/bin/reaction-plugin-ipset";

```suggestion
            path = "${cfg.package.plugins.reaction-plugin-ipset}/bin/reaction-plugin-ipset";
```
