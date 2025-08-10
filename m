From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Factor out the NixOS `meta.maintainers` module
Date: Sun, 10 Aug 2025 11:40:30 +0000
Message-ID: <431450.rc2265244151@nixpkgs.nixlore.dev>
In-Reply-To: <431450.rc2257921864@nixpkgs.nixlore.dev>
References: <431450@nixpkgs.nixlore.dev> <431450.rc2257921864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431450#discussion_r2265244151
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/modules/generic/meta-maintainers.nix b/modules/generic/meta-maintainers.nix
> @@ -0,0 +1,61 @@
> [...]
> +    ;
> +
> +  maintainer = mkOptionType {
> +    name = "maintainer";
> +    check = email: lib.elem email (lib.attrValues lib.maintainers);
> +    merge =
> +      loc: defs:
> +      lib.listToAttrs (lib.singleton (lib.nameValuePair (lib.last defs).file (lib.last defs).value));

I've done that countless times, but thanks, it works!
