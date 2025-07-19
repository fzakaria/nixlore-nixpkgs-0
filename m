From: "rudesome" <rudesome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azure-pipelines-agent: init at v4.272.0
Date: Sat, 19 Jul 2025 11:26:23 +0000
Message-ID: <426308.rc2217292093@nixpkgs.nixlore.dev>
In-Reply-To: <426308.rc2215581491@nixpkgs.nixlore.dev>
References: <426308@nixpkgs.nixlore.dev> <426308.rc2215581491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426308#discussion_r2217292093
X-GitHub-Login: rudesome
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

i tried to get this working with `--set-default`, but none seems to work, while search for examples i found a comment saying it is failing while extending the HOME var:

https://github.com/cjlarose/tfenv-nix/blob/63d3916a84355e27bb7a84549f63508b4ff93caf/packages/tfenv/default.nix#L20-L21
