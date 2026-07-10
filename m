From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald: migrate to RFC 42-style settings
Date: Fri, 10 Jul 2026 13:54:06 +0000
Message-ID: <536538.rc3559427986@nixpkgs.nixlore.dev>
In-Reply-To: <536538.patch.337890d592b1@nixpkgs.nixlore.dev>
References: <536538@nixpkgs.nixlore.dev> <536538.patch.337890d592b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536538#discussion_r3559427986
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
> @@ -10,111 +9,68 @@ let
> [...]
>  
>    config = {
> +    services.journald.settings.Journal = {
> +      # create-log-dirs = false in our systemd build means /var/log/journal is
> +      # absent, so systemd's "auto" default is volatile. Keep it persistent.
> +      Storage = lib.mkDefault "persistent";
> +      # "keep" isn't systemd's default since v258, so set it explicitly.
> +      Audit = lib.mkDefault "keep";

i guess this could be typed option module defaults, but there seems to be a bit of a disagreement about approach between isabel and will, so not quite sure how to proceed with this.
