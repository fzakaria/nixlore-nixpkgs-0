From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpmBuildHook: init and migrate some packages
Date: Sat, 06 Jun 2026 17:44:24 +0000
Message-ID: <487046.rc3367964764@nixpkgs.nixlore.dev>
In-Reply-To: <487046.patch.3b8d94ca86e5@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev> <487046.patch.3b8d94ca86e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046#discussion_r3367964764
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/pnpm.section.md b/doc/hooks/pnpm.section.md
> @@ -0,0 +1,142 @@
> [...]
> +    inherit (finalAttrs) pname version src;
> +    inherit pnpm;
> +    fetcherversion = 4;
> +    hash = lib.fakeHash;
> +  };
> +
> +  nativeBuildInputs = [
> +    pnpmConfigHook

Not adding `pnpm` itself? It is a requirement of both `pnpm{Config,Build}Hook`...
