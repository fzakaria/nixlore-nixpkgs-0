From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wtp: init at 2.10.3
Date: Sat, 18 Jul 2026 16:32:56 +0000
Message-ID: <539946.rc3608745873@nixpkgs.nixlore.dev>
In-Reply-To: <539946.patch.09009d3835d3@nixpkgs.nixlore.dev>
References: <539946@nixpkgs.nixlore.dev> <539946.patch.09009d3835d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539946#discussion_r3608745873
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wt/wtp/package.nix b/pkgs/by-name/wt/wtp/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  subPackages = [ "cmd/wtp" ];
> +  __structuredAttrs = true;
> +
> +  nativeCheckInputs = [ gitMinimal ];
> +
> +  preCheck = ''
> +    if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then

Please make this unconditional. The sandbox is the default on linux.
