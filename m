From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald: migrate to RFC 42-style settings
Date: Sun, 06 Sep 2026 04:30:45 +0000
Message-ID: <536538.rc3942931785@nixpkgs.nixlore.dev>
In-Reply-To: <536538.rc3938424847@nixpkgs.nixlore.dev>
References: <536538@nixpkgs.nixlore.dev> <536538.rc3938424847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536538#discussion_r3942931785
X-GitHub-Login: ElvishJerricco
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

Removing / renaming options like this is pretty par for the course in a nixos release.
