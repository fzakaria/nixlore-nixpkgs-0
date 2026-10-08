From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] maintainers: add composable affiliation metadata ("functional identities")
Date: Thu, 08 Oct 2026 10:35:32 +0000
Message-ID: <568731.rc4217860160@nixpkgs.nixlore.dev>
In-Reply-To: <568731.patch.40660cc7be23@nixpkgs.nixlore.dev>
References: <568731@nixpkgs.nixlore.dev> <568731.patch.40660cc7be23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568731#discussion_r4217860160
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/default.nix b/maintainers/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +      fallbackMaintainers = map dropAffiliation fullData.fallbackMaintainers;
> +    };
> +in
> +{
> +  maintainer-list = builtins.mapAttrs (
> +    _: m:
> +    if m ? affiliation then
> +      m // { affiliation = builtins.mapAttrs (_: expandAffiliationData m) m.affiliation; }

Style/perf nit: It's better to `inherit (builtins) mapAttrs` in the top let scope to cause fewer lookups.
It doesn't really matter at this small scale, but it's still a style we should apply consistently.
