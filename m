From: "boogiewoogit" <boogiewoogit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/oauth2-proxy-multi: init
Date: Sat, 28 Nov 2026 08:22:02 +0000
Message-ID: <576051.rc4726185349@nixpkgs.nixlore.dev>
In-Reply-To: <576051.rc4725627810@nixpkgs.nixlore.dev>
References: <576051@nixpkgs.nixlore.dev> <576051.rc4725627810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576051#discussion_r4726185349
X-GitHub-Login: boogiewoogit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/oauth2-proxy-multi.nix b/nixos/modules/services/security/oauth2-proxy-multi.nix
> @@ -0,0 +1,417 @@
> [...]
> +    package = lib.mkPackageOption pkgs "oauth2-proxy" { };
> +
> +    configureNginx = lib.mkOption {
> +      default = config.services.nginx.enable;
> +      defaultText = "services.nginx.enable";
> +      type = lib.types.bool;
> +      description = ''
> +        Automatic configuration of `services.nginx.virtualHosts.$${services.oauth2-proxy-multi.clients.<name>.domain}` to use oauth2-proxy, for every client defined in `services.oauth2-proxy-multi.clients`.

Hmm, I think keeping it and rewording to make this clearer is worth it. With double-digit clients behind oauth2-proxy, it's nice having to write a little less boilerplate. What do you think?
