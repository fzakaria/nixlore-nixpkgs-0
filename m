From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] music-assistant: update option format of Avahi module
Date: Thu, 29 Oct 2026 12:17:39 +0000
Message-ID: <580111.rc4412196643@nixpkgs.nixlore.dev>
In-Reply-To: <580111.patch.c28aa790d4e5@nixpkgs.nixlore.dev>
References: <580111@nixpkgs.nixlore.dev> <580111.patch.c28aa790d4e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580111#discussion_r4412196643
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
> @@ -153,9 +154,10 @@ in
> [...]
>          openFirewall = lib.mkIf cfg.openFirewall true;
> -        publish = {
> -          enable = true;
> -          userServices = true;
> +        settings.publish = {
> +          disable-publishing = mkDefault false;
> +          disable-user-service-publishing = mkDefault false;
> +          publish-addresses = mkDefault true;

```suggestion
          disable-publishing = false;
          disable-user-service-publishing = false;
          publish-addresses = true;
```
