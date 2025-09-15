From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: build from source
Date: Mon, 15 Sep 2025 16:23:08 +0000
Message-ID: <442910.rc2349512054@nixpkgs.nixlore.dev>
In-Reply-To: <442910.patch.92e88666c246@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev> <442910.patch.92e88666c246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910#discussion_r2349512054
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
> @@ -7,44 +7,319 @@
> [...]
> +      apps =
> +        lib.genAttrs
> +          (builtins.filter (
> +            shipped_app:
> +            !builtins.pathExists "${src}/apps/${shipped_app}"
> +            # The source of this app is not publicly available
> +            && shipped_app != "support"
> +          ) (builtins.fromJSON (builtins.readFile "${src}/core/shipped.json")).shippedApps)

I suppose this also triggers IFD? We can get rid of it relatively easy though, by just hardcoding the list of shipped apps per release. It doesn't change often and can be easily copied from the shipped.json for each new major version.
