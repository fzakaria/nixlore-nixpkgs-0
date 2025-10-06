From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: add externalPath
Date: Mon, 06 Oct 2025 11:22:02 +0000
Message-ID: <447832.rc2405793186@nixpkgs.nixlore.dev>
In-Reply-To: <447832.patch.3106949fd710@nixpkgs.nixlore.dev>
References: <447832@nixpkgs.nixlore.dev> <447832.patch.3106949fd710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447832#discussion_r2405793186
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
> @@ -223,6 +223,15 @@ checkConfigError 'A definition for option .* is not of type .path in the Nix sto
>  checkConfigError 'A definition for option .* is not of type .path in the Nix store.. Definition values:\n\s*- In .*: ".*/store/.links"' config.pathInStore.bad4 ./types.nix
>  checkConfigError 'A definition for option .* is not of type .path in the Nix store.. Definition values:\n\s*- In .*: "/foo/bar"' config.pathInStore.bad5 ./types.nix
>  
> +# types.externalPath
> +checkConfigOutput '".*/foo/bar"' config.externalPath.ok1 ./types.nix

I think these checks are a bit too vague probably? Would we notice a breakage?
