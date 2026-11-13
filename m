From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] odhcpd: init at 0-unstable-2026-11-08
Date: Fri, 13 Nov 2026 19:34:56 +0000
Message-ID: <586551.rc4567753151@nixpkgs.nixlore.dev>
In-Reply-To: <586551.patch.71926f50fd5c@nixpkgs.nixlore.dev>
References: <586551@nixpkgs.nixlore.dev> <586551.patch.71926f50fd5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586551#discussion_r4567753151
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/odhcpd.nix b/nixos/modules/services/networking/odhcpd.nix
> @@ -0,0 +1,158 @@
> [...]
> +      // {
> +        description = "UCI configuration (section type, then section name, then options)";
> +      };
> +
> +    generate =
> +      name: value:
> +      let
> +        quote = v: lib.escapeShellArg (if lib.isBool v then (if v then "1" else "0") else toString v);

This toString here feels kinda dubious. For some config options like [leasetrigger](https://openwrt.org/docs/techref/odhcpd#odhcpd_section) the user might try to provide a file in their nix repository like `leasefile = ./lease_change.sh`. This toString would cause that file to not be copied into the store and just stay as a string. 

We could make quote handle this by first doing an isPath check
```
quote = v: lib.escapeShellArg (
  if lib.isBool v then (if v then "1" else "0")
  else if lib.isPath v then "${v}"
  else toString v
);
```
Or we could just remove `lib.types.path` from the allowed `atom` set above and force users to pass in strings.
