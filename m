From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atuin: add system-wide atuin program option
Date: Wed, 08 Apr 2026 12:01:49 +0000
Message-ID: <498887.rc3051166928@nixpkgs.nixlore.dev>
In-Reply-To: <498887.patch.3770285fd9bd@nixpkgs.nixlore.dev>
References: <498887@nixpkgs.nixlore.dev> <498887.patch.3770285fd9bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498887#discussion_r3051166928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/atuin.nix b/nixos/modules/programs/atuin.nix
> @@ -0,0 +1,234 @@
> [...]
> +            str
> +          ];
> +          primOrPrimAttrs = either prim (attrsOf prim);
> +          entry = either prim (listOf primOrPrimAttrs);
> +          entryOrAttrsOf = t: either entry (attrsOf t);
> +          entries = entryOrAttrsOf (entryOrAttrsOf entry);
> +        in
> +        attrsOf entries // { description = "Atuin configuration"; };

Is this not just toml?
