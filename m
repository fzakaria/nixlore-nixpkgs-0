From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald: migrate to RFC 42-style settings
Date: Sun, 06 Sep 2026 07:46:35 +0000
Message-ID: <536538.rc3943337124@nixpkgs.nixlore.dev>
In-Reply-To: <536538.rc3938424847@nixpkgs.nixlore.dev>
References: <536538@nixpkgs.nixlore.dev> <536538.rc3938424847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536538#discussion_r3943337124
X-GitHub-Login: doronbehar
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

Yea I too think it is a pretty trivial rename with no downgrade of features or alike, and those who follow `nixos-unstable` should be ready for confronting such renames.
