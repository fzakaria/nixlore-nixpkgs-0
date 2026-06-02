From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpmBuildHook: init and migrate some packages
Date: Tue, 02 Jun 2026 17:53:11 +0000
Message-ID: <487046.rc3343318628@nixpkgs.nixlore.dev>
In-Reply-To: <487046.rc3342709994@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev> <487046.rc3342709994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046#discussion_r3343318628
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/pnpm.section.md b/doc/hooks/pnpm.section.md
> @@ -0,0 +1,142 @@
> [...]
> +    inherit pnpm;
> +    fetcherversion = 3;
> +    hash = lib.fakeHash;
> +  }
> +
> +  dontPnpmBuild = true;
> +  postBuild = ''
> +    pnpmBuildHook

IIUC `runHook`'s main porpuse is executing all the hooks that are named the same (so if a package/builder sets `pnpmBuildHook`, instead of one `pnpmBuildHook` overwriting another, all of those will be executed). I don't think we'd want this behaviour, instead packages/builders should add `preBuild` and `postBuild` hooks.

We should sync the final "add or not add `runHook`" decision with [`pnpmBuildPhase`](https://github.com/NixOS/nixpkgs/commit/93f0ac6a3b4951140d72fa6a854910d35f7b119c#diff-45dc23c03bd02b162cf7ae0b4d7ac932531cff2fa675e7c6138154bd0a6b9c1dR42-R48) probably.

Also looking at the npm build hook, it just creates a `npmBuildHook` function with the logic surrounded by pre and post hooks instead of `runHook`ing the main logic (but the main logic is not extracted into a separate function). 

I haven't observed any difference in the log output of the builds and I'm not too attached to either sides of the argument, feel free to use whichever you want :)
