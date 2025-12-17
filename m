From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 17 Dec 2025 22:49:58 +0000
Message-ID: <446307.rc2628897843@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2616409552@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2616409552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2628897843
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -524,123 +495,152 @@ in
> [...]
> +        ${lib.strings.concatMapStringsSep "\n---\n" builtins.toJSON cfg.settings.acquisitions}
>          ---
>        '';
>  
>        scriptArray = [
> -        "set -euo pipefail"
> -        "${lib.getExe' pkgs.coreutils "mkdir"} -p '${hubDir}'"
> +        "mkdir -p '${hubDir}'"

good catch. Thanks!
