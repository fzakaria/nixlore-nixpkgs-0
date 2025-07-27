From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Sun, 27 Jul 2025 09:52:53 +0000
Message-ID: <426875.rc2233890829@nixpkgs.nixlore.dev>
In-Reply-To: <426875.rc2218159097@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev> <426875.rc2218159097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#discussion_r2233890829
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,924 @@
> [...]
> +        name = cfg.user;
> +        description = lib.mkDefault "CrowdSec service user";
> +        isSystemUser = true;
> +        group = cfg.group;
> +        extraGroups = [ "systemd-journal" ];
> +      };
> +
> +      users.groups.${cfg.group} = lib.mapAttrs (name: lib.mkDefault) { };

(I’m not the mentioned user, but I’d like to make my case for `DynamicUser`.)

> why does every other new [#NixOS](https://c3d2.social/tags/NixOS) module need to use DynamicUser

[RFC 0052]

> It is not compatible with easily providing sops secrets

[systemd credentials] may be used

> and using LoadCredentials is just a pain in the ass.

fair enough.
In my opinion, the module should—if possible—abstract this.
[forgejo does][1], as do [nextcloud][3], [paperless][4], [lemmy][5], and many others.

> it usually has negligible benefits.

Using dynamicUser means we don’t need to persist state in the form of a UID mapping, and is [recommended for NixOS modules unless ‘problematic’][2]. It may indeed be problematic for crowdsec—I haven’t yet had a chance to check what capabilities it needs to acquire logs. If it does work, I believe it is the best option.

[systemd credentials]: https://dee.underscore.world/blog/systemd-credentials-nixos-containers/

[RFC 0052]: https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md

[1]: https://github.com/NixOS/nixpkgs/blob/128cdc5934eed1a4d28b11d501ed2695233aa1f1/nixos/modules/services/misc/forgejo.nix#L448-L463
[2]: https://github.com/NixOS/nixpkgs/blob/369c7fde764b2a3151d9a12a439da72bd11aba4e/nixos/modules/misc/ids.nix#L4-L19
[3]: https://github.com/NixOS/nixpkgs/blob/128cdc5934eed1a4d28b11d501ed2695233aa1f1/nixos/modules/services/web-apps/nextcloud.nix#L144-L188
[4]: https://github.com/NixOS/nixpkgs/blob/128cdc5934eed1a4d28b11d501ed2695233aa1f1/nixos/modules/services/misc/paperless.nix#L442-L444
[5]: https://github.com/NixOS/nixpkgs/blob/128cdc5934eed1a4d28b11d501ed2695233aa1f1/nixos/modules/services/web-apps/lemmy.nix#L345-L348
