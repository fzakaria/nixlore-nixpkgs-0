From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Mon, 16 Mar 2026 12:52:50 +0000
Message-ID: <478109.rc2940191116@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2936550964@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2936550964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2940191116
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
> @@ -109,15 +154,16 @@ in
> [...]
>  
>      nodes = mkOption {
>        type = types.lazyAttrsOf config.node.type;
> +      default = { };
>        visible = "shallow";
>        description = ''
> -        An attribute set of NixOS configuration modules.
> +        An attribute set of NixOS configuration modules representing QEMU vms that can be started during a test.

Thanks @Atemu for sketching out this actionable roadmap. This is indeed what we had in mind; the amount of CPU time we'd save with a more lightweight default almost argues for itself, so of course we're going to follow up on this first step.

However, I am with @Ma27 in that this should wait until this PR and #479968 (the docs) have been merged.
