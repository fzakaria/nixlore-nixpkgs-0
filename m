From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwen-code: 0.16.0 -> 0.23.4
Date: Wed, 16 Sep 2026 06:05:17 +0000
Message-ID: <563550.rc4022966016@nixpkgs.nixlore.dev>
In-Reply-To: <563550.patch.81e31c1760a1@nixpkgs.nixlore.dev>
References: <563550@nixpkgs.nixlore.dev> <563550.patch.81e31c1760a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563550#discussion_r4022966016
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qw/qwen-code/package.nix b/pkgs/by-name/qw/qwen-code/package.nix
> @@ -1,39 +1,92 @@
> [...]
> +  makeSetupHook,
> +  writeText,
>  }:
>  
> +let
> +  # Darwin openpty/forkpty shim (fixes node-pty build when node-gyp
> +  # picks up Node's util.h instead of the SDK header)
> +  darwinOpenptyHook =

What's the source of this?  If it's from https://github.com/numtide/llm-agents.nix/blob/bf74a12e8ec079637913289e245d9055d5cfc95b/packages/darwinOpenptyHook/package.nix, give attribution.  Also, from the issue referrenced here, can we just remove node-pty?
