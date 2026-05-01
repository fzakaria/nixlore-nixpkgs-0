From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmalert: Fail if encountering missing rule paths
Date: Fri, 01 May 2026 13:29:09 +0000
Message-ID: <514441.rc3173342927@nixpkgs.nixlore.dev>
In-Reply-To: <514441.rc3173312163@nixpkgs.nixlore.dev>
References: <514441@nixpkgs.nixlore.dev> <514441.rc3173312163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514441#discussion_r3173342927
X-GitHub-Login: antifuchs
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

If integers weren't allowed value types, that it true. But [unfortunately](https://github.com/NixOS/nixpkgs/pull/514441/changes/BASE..29bdb29ab29bc50c90b91de29e982401e8a16328#diff-f0a6fa25777b91e08c1dc885a53ce907ffab2103ac70193434ae4c3e5d248d75R20-R23)...
