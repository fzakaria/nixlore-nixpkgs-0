From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cloudquery plugins architecture
Date: Wed, 14 Oct 2026 09:05:21 +0000
Message-ID: <573125.rc4268811971@nixpkgs.nixlore.dev>
In-Reply-To: <573125.patch.37f53dcfa006@nixpkgs.nixlore.dev>
References: <573125@nixpkgs.nixlore.dev> <573125.patch.37f53dcfa006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573125#discussion_r4268811971
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudquery/package.nix b/pkgs/by-name/cl/cloudquery/package.nix
> @@ -5,58 +5,213 @@
> [...]
> +
> +        postInstall = ''
> +          mv $out/bin/${pluginName} $out/bin/cloudquery-${pluginType}-${pluginName}
> +          rm -f $out/bin/gen
> +        ''
> +        + postInstall;
> +
> +        meta = {

This overrides whatever comes from sources.nix or destinations.nix. Merge properly instead.
