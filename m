From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmd-server: 1.13.0 -> 1.14.1
Date: Mon, 23 Mar 2026 17:43:52 +0000
Message-ID: <502650.rc2976585463@nixpkgs.nixlore.dev>
In-Reply-To: <502650@nixpkgs.nixlore.dev>
References: <502650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502650#discussion_r2976585463
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fm/fmd-server/web-ui.nix b/pkgs/by-name/fm/fmd-server/web-ui.nix
> @@ -0,0 +1,47 @@
> [...]
> +  '';
> +  pnpmDeps = fetchPnpmDeps {
> +    inherit (finalAttrs) pname version src;
> +    inherit pnpm;
> +    sourceRoot = "${finalAttrs.src.name}/web";
> +    fetcherVersion = 3;
> +    hash = "sha256-fgqNaFQ4+uJxXzDJJq+D0+EFaLaYR+WUzi5kGq5ezjs=";
> +  };

If you'd put this attribute in `package.nix`, you'd enjoy automatic updates of this hash too, if you'd use `nix-update`.
