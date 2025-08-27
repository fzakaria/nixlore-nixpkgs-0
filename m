From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/crowdsec: init module
Date: Wed, 27 Aug 2025 15:18:40 +0000
Message-ID: <437310.rc2304315789@nixpkgs.nixlore.dev>
In-Reply-To: <437310.patch.a2c6b5e6af20@nixpkgs.nixlore.dev>
References: <437310@nixpkgs.nixlore.dev> <437310.patch.a2c6b5e6af20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437310#discussion_r2304315789
X-GitHub-Login: MattSturgeon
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

`addErrorContext` text should usually be phrased as a "while ...", e.g. "while extracting a port from URL: ${url}".

grepping treewide for `addErrorContext` may yield some inspiration and/or best practices.

---

Q1: where does url come from? Would it make sense for "has a port suffix" to be part of the relevant option-type's `check` function?

Q2: do we need to handle URLs that have additional stuff _after_ the port segment? E.g. `/`paths, `?`queries, `#`anchors, etc. _I guess_ `toInt` will handle those by throwing an error... Is that acceptable here?
