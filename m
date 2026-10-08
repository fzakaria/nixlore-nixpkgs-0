From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] maintainers: add composable affiliation metadata ("functional identities")
Date: Thu, 08 Oct 2026 14:24:12 +0000
Message-ID: <568731.rc4220161408@nixpkgs.nixlore.dev>
In-Reply-To: <568731.rc4217860160@nixpkgs.nixlore.dev>
References: <568731@nixpkgs.nixlore.dev> <568731.rc4217860160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568731#discussion_r4220161408
X-GitHub-Login: osnyx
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

TIL that's also a thing for builtins D:

Adapted, thanks.
