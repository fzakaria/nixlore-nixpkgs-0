From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald: migrate to RFC 42-style settings
Date: Fri, 04 Sep 2026 22:59:33 +0000
Message-ID: <536538.rc3938424847@nixpkgs.nixlore.dev>
In-Reply-To: <536538.patch.337890d592b1@nixpkgs.nixlore.dev>
References: <536538@nixpkgs.nixlore.dev> <536538.patch.337890d592b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536538#discussion_r3938424847
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
> @@ -10,111 +9,65 @@ let
> [...]
> +      [ "services" "journald" "audit" ]
> +      [ "services" "journald" "settings" "Journal" "Audit" ]
> +    )
> +    (lib.mkRemovedOptionModule [
> +      "services"
> +      "journald"
> +      "extraConfig"
> +    ] "Use services.journald.settings.Journal instead.")

We should restore the option for one release cycle and add this message to `warnings` meantime
