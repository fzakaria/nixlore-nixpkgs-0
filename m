From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald: migrate to RFC 42-style settings
Date: Thu, 02 Jul 2026 03:23:51 +0000
Message-ID: <536538.rc3510257008@nixpkgs.nixlore.dev>
In-Reply-To: <536538.patch.337890d592b1@nixpkgs.nixlore.dev>
References: <536538@nixpkgs.nixlore.dev> <536538.patch.337890d592b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536538#discussion_r3510257008
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
> @@ -10,107 +9,94 @@ let
> [...]
> +    (lib.mkRemovedOptionModule
> +      [
> +        "services"
> +        "journald"
> +        "audit"
> +      ]
> +      "Use services.journald.settings.Journal.Audit instead. The previous default of `keep` corresponds to leaving the setting unset."
> +    )

The default value we had set was actually load-bearing, so we need to set its default to `keep`. I think the previous description of the option was incorrect about what happens when the setting is unset. That's how it *used* to work, but it changed in 258 [and we had to switch to `keep` as the default](https://github.com/NixOS/nixpkgs/pull/427968/changes/5da25f9301751108d30562b4e86561a36f3cebcf) (my bad for not updating the description). Since that's not the upstream default, we do have to set that ourselves.

Also, this should be a `mkRenamedOptionModule`. That still works fine even when there's no actual `mkOption` for a freeform module setting.
