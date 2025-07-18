From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azure-pipelines-agent: init at v4.272.0
Date: Fri, 18 Jul 2025 09:33:37 +0000
Message-ID: <426308.rc2215581491@nixpkgs.nixlore.dev>
In-Reply-To: <426308.patch.25a901c9f63e@nixpkgs.nixlore.dev>
References: <426308@nixpkgs.nixlore.dev> <426308.patch.25a901c9f63e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426308#discussion_r2215581491
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-pipelines-agent/package.nix b/pkgs/by-name/az/azure-pipelines-agent/package.nix
> @@ -0,0 +1,262 @@
> [...]
> +      # link the Alpine Node flavors.
> +      mkdir -p $out/lib/externals
> +      ln -s ${nodejs_20} $out/lib/externals/node20_1
> +    ''
> +    + ''
> +      # Use makeWrapperArgs to point to the launcher
> +      makeWrapperArgs+=(
> +        --run 'export AGENT_ROOT="''${AGENT_ROOT:-"$HOME/.azure-agent"}"'

Uhm, `--set-default` exists: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/make-wrapper.sh#L20
