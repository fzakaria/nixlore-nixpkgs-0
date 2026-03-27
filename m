From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Fri, 27 Mar 2026 14:50:57 +0000
Message-ID: <503858.rc3001458409@nixpkgs.nixlore.dev>
In-Reply-To: <503858.rc3000344675@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.rc3000344675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r3001458409
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -368,7 +497,15 @@ let
> [...]
>          ) secretsRaw;
> -        stringOrDefault = str: def: if str == "" then def else str;
> +
> +        # Change the _secret values inside the set by the path
> +        setWithSecretsReplaced = mapAttrsRecursiveCond' (as: !(isAttrs as && hasAttr attr as)) (
> +          path: item:
> +          if (isAttrs item && hasAttr attr item) then
> +            sanitizePath "@.${concatMapStringsSep "." (n: ''"${n}"'') path}@"

That will surely be better indeed. I will test with some strings that include quotes and all.
