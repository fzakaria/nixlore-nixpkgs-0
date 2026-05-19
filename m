From: "epicrazzmatazz" <epicrazzmatazz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/suricata: add support for NFQUEUE packet capture mode
Date: Tue, 19 May 2026 21:06:07 +0000
Message-ID: <519957.rc3269620745@nixpkgs.nixlore.dev>
In-Reply-To: <519957.rc3269471119@nixpkgs.nixlore.dev>
References: <519957@nixpkgs.nixlore.dev> <519957.rc3269471119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519957#discussion_r3269620745
X-GitHub-Login: epicrazzmatazz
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

I was aiming to be consistent with the style of the other option definitions in settings.nix, which all have a `with types;` statement. Is it important to rewrite the other options' types to be consistent with the `types.nullOr` style?
