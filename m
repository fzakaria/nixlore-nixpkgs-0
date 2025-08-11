From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Factor out the NixOS `meta.maintainers` module
Date: Mon, 11 Aug 2025 17:51:10 +0000
Message-ID: <431450.rc2267556782@nixpkgs.nixlore.dev>
In-Reply-To: <431450.rc2257932168@nixpkgs.nixlore.dev>
References: <431450@nixpkgs.nixlore.dev> <431450.rc2257932168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431450#discussion_r2267556782
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/modules/generic/meta-maintainers.nix b/modules/generic/meta-maintainers.nix
> @@ -0,0 +1,61 @@
> [...]
> +    mkOption
> +    mkOptionType
> +    types
> +    ;
> +
> +  maintainer = mkOptionType {
> +    name = "maintainer";
> +    check = email: lib.elem email (lib.attrValues lib.maintainers);

Good idea. Are you thinking of a `meta.isMaintainer` (`functionTo bool`) option?
