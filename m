From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Sat, 28 Feb 2026 14:45:28 +0000
Message-ID: <478109.rc2867532825@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2779538220@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2779538220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2867532825
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
> @@ -261,6 +280,7 @@ in
>    };
>  
>    config = {
> +    _module.args.allMachines = config.allMachines;

> config.allMachines is not defined at the stage where nixos/lib/testing/network.nix is applied.

I feel like I'm misunderstandign something, can you elaborate on that? It's a module being evaluated in the same `evalModules` call as `nodes.nix`, no?
