From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Sun, 15 Mar 2026 12:48:37 +0000
Message-ID: <478109.rc2936699447@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2936550964@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2936550964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2936699447
X-GitHub-Login: Ma27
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

I think I agree here, yes. I especially cannot come up with an alternate generic name for nodes that's reasonably good and would save the migration effort.

But this PR is a beast already (not a surprise given what had to be done!), so I have a strong opinion on doing this in a follow-up to get this one out sooner than later.
