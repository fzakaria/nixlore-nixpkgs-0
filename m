From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald: migrate to RFC 42-style settings
Date: Tue, 14 Jul 2026 02:57:10 +0000
Message-ID: <536538.rc3575725910@nixpkgs.nixlore.dev>
In-Reply-To: <536538.rc3559427986@nixpkgs.nixlore.dev>
References: <536538@nixpkgs.nixlore.dev> <536538.rc3559427986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536538#discussion_r3575725910
X-GitHub-Login: ElvishJerricco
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

I don't mind whether it's `mkDefault` or `mkOption`; I was pointing out that `mkRemovedOptionModule` was incorrect when `mkRenamedOptionModule` can work, and that having a `mkOption` just to use upstream defaults is worse than simply not having it set at all, and that constraining the types of options in `mkOption` is bad when we historically do not keep those constraints up to date. If we have to set a different default than upstream, it can make sense to have a `mkOption` for it, though personally I don't see a point in adding redundancy between our docs and theirs like that when users are expected to look at `journald.conf(5)` for everything else in `settings`.
