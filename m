From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moonshine: Use upstream service definition
Date: Tue, 03 Nov 2026 14:55:41 +0000
Message-ID: <582705.rc4456352010@nixpkgs.nixlore.dev>
In-Reply-To: <582705.rc4456204391@nixpkgs.nixlore.dev>
References: <582705@nixpkgs.nixlore.dev> <582705.rc4456204391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582705#discussion_r4456352010
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -152,27 +146,17 @@ in
> [...]
> -          "char-drm rw"
> -          "char-nvidia rw"
> -          "char-nvidia-uvm rw"
> +    systemd = {
> +      packages = [ cfg.package ];
> +
> +      services."moonshine@${cfg.user}" = {
> +        overrideStrategy = "asDropin";

Yeah, just tested it again. If I do not specify `asDropin`, the unit is created as a stand-alone service in `/etc/systemd/system/moonshine@tlater.service`, and hence isn't treated as a dropin by systemd. This line is necessary.
