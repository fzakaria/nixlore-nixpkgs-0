From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/suricata: add support for NFQUEUE packet capture mode
Date: Tue, 19 May 2026 21:16:21 +0000
Message-ID: <519957.rc3269681430@nixpkgs.nixlore.dev>
In-Reply-To: <519957.rc3269471119@nixpkgs.nixlore.dev>
References: <519957@nixpkgs.nixlore.dev> <519957.rc3269471119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519957#discussion_r3269681430
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/suricata/settings.nix b/nixos/modules/services/networking/suricata/settings.nix
> @@ -513,6 +513,69 @@ in
>        '';
>      };
>  
> +    # set defaults according to upstream suricata.yaml.in
> +    "nfq" = mkOption {
> +      type =
> +        with types;
> +        nullOr (submodule {

Yeah, we do unfortunately still have a lot of `with` statements in many places, but they really shouldn't be used in larger scopes like these, as they can make the code harder to understand (e.g. "where does this variable come from?"), both for humans and static analyzers / LSPs. The only valid use for them I can think of right now is the `meta.maintainers` list in a package definition...
