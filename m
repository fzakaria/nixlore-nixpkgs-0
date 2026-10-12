From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Mon, 12 Oct 2026 09:21:13 +0000
Message-ID: <569770.rc4246430683@nixpkgs.nixlore.dev>
In-Reply-To: <569770.r5488519608@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.r5488519608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4246430683
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode2/package.nix b/pkgs/by-name/op/opencode2/package.nix
> @@ -0,0 +1,239 @@
> [...]
> +      config = "${finalAttrs.finalPackage}/share/cli.json";
> +    };
> +    node_modules = node_modules finalAttrs;
> +    updateScript = nix-update-script {
> +      extraArgs = [
> +        "--subpackage"
> +        "node_modules"
> +      ];

I don't think this will work as expected. See https://github.com/NixOS/nixpkgs/pull/572946/changes#diff-05ed142f628a393fee44fb7eeb3c866815366f1a93d81495fdbbcba1347e7325R214-R219
