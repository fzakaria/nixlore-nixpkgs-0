From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/crowdsec: init module
Date: Tue, 02 Sep 2025 23:17:14 +0000
Message-ID: <437310.rc2317386615@nixpkgs.nixlore.dev>
In-Reply-To: <437310.rc2304315789@nixpkgs.nixlore.dev>
References: <437310@nixpkgs.nixlore.dev> <437310.rc2304315789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437310#discussion_r2317386615
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,959 @@
> [...]
> +
> +      users.groups.${cfg.group} = lib.mapAttrs (name: lib.mkDefault) { };
> +
> +      networking.firewall.allowedTCPPorts =
> +        let
> +          parsePortFromURLOption =
> +            url: option:
> +            builtins.addErrorContext "`${option}` requires a port to be specified, but we failed to parse a port from '${url}'" (

Nah, if we had a `services.crowdsec.listen_uri` option, we could define it as:

```nix
listen_uri = lib.mkOption {
  description = "...";
  type = lib.types.strMatching "/regex-for-uri-with-port/";
}
```

But we don't have such an option (and I don't think we need one at the moment). So I guess we just need to add an assert with a nice message to the `parsePortFromURLOption` function.
