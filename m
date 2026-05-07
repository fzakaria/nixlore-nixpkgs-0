From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.tomlua: init at 1.1.5
Date: Thu, 07 May 2026 07:42:56 +0000
Message-ID: <516854.rc3199730149@nixpkgs.nixlore.dev>
In-Reply-To: <516854.rc3198152436@nixpkgs.nixlore.dev>
References: <516854@nixpkgs.nixlore.dev> <516854.rc3198152436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516854#discussion_r3199730149
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -1240,6 +1240,42 @@ in
> [...]
> +      __structuredAttrs = true;
> +      strictDeps = true;
> +      src = fetchFromGitHub {
> +        owner = "BirdeeHub";
> +        repo = "tomlua";
> +        tag = "v${finalAttrs.version}";
> +        hash = "sha256-kdvMDU6pkB/AEmUKlcKyNLMgWbLC6A4454UnA+WlDkM=";
> +      };

I don't see a compelling reason for it not to be part of the generated luarocks package set (thereby unnecessarily increasing the maintenance burden).
Not wanting to rely on luarocks and wanting a smaller closure size are not reason enough.
