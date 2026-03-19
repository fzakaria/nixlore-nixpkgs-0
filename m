From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: eliminate unnecessary `__curPos` usage in nixpkgs
Date: Thu, 19 Mar 2026 18:47:34 +0000
Message-ID: <491160.rc2962048327@nixpkgs.nixlore.dev>
In-Reply-To: <491160.rc2836722250@nixpkgs.nixlore.dev>
References: <491160@nixpkgs.nixlore.dev> <491160.rc2836722250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491160#discussion_r2962048327
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mir/common.nix b/pkgs/servers/mir/common.nix
> @@ -264,7 +264,7 @@ stdenv.mkDerivation (
>              # Have to double-wrap it...
>              installPhase = oa.installPhase + ''
>                wrapProgram $out/bin/update-source-version \
> -                --add-flag '--file=${lib.strings.removeSuffix "/common.nix" __curPos.file}/default.nix'
> +                --add-flag '--file=pkgs/servers/mir/default.nix'

This works as-is. Same situation as the wine update script — update scripts run from the nixpkgs root, so the relative path is correct for both nix evaluation and file editing. Using pkgs.path would give a Nix store path, which wouldn't be writable by the update script when it needs to modify the file.
