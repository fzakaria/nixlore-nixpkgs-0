From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Mon, 12 Oct 2026 13:27:35 +0000
Message-ID: <569770.rc4248545149@nixpkgs.nixlore.dev>
In-Reply-To: <569770@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4248545149
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode2/package.nix b/pkgs/by-name/op/opencode2/package.nix
> @@ -0,0 +1,239 @@
> [...]
> +  env.OPENCODE_VERSION = finalAttrs.version;
> +  env.OPENCODE_CHANNEL = "prod";
> +  env.NODE_OPTIONS = "--max-old-space-size=4096";
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    cp -R ${finalAttrs.passthru.node_modules}/. .

Same comment as https://github.com/NixOS/nixpkgs/pull/572946#discussion_r4248473244, although I'm gonna assume this (anti-)pattern was inherited from `opencode` v1's package?

EDIT, yep: https://github.com/NixOS/nixpkgs/blob/013626a329e6cd41b37a71578920203407ce03b8/pkgs/by-name/op/opencode/package.nix#L134
