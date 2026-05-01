From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmalert: Fail if encountering missing rule paths
Date: Fri, 01 May 2026 13:21:55 +0000
Message-ID: <514441.rc3173312163@nixpkgs.nixlore.dev>
In-Reply-To: <514441.patch.29bdb29ab29b@nixpkgs.nixlore.dev>
References: <514441@nixpkgs.nixlore.dev> <514441.patch.29bdb29ab29b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514441#discussion_r3173312163
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/vmalert.nix b/nixos/modules/services/monitoring/vmalert.nix
> @@ -25,14 +25,16 @@ let
> [...]
> +
>    mkLine =
>      key: value:
>      if value == true then
>        "-${key}"
>      else if isList value then
> -      concatMapStringsSep " " (v: "-${key}=${escapeShellArg (toString v)}") value
> +      concatMapStringsSep " " (v: "-${key}=${escapeShellArg (mkCliVal v)}") value

This seems overly complicated. It seems way easier to just do `escapeShellArg "${v}"`, no?
