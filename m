From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark as broken on darwin (last successful Hydra build 2024)
Date: Wed, 16 Sep 2026 23:34:56 +0000
Message-ID: <563346.c5706109482@nixpkgs.nixlore.dev>
In-Reply-To: <563346@nixpkgs.nixlore.dev>
References: <563346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563346#issuecomment-5706109482
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> zitadel shows up in the eval as removed, but shouldn't: https://hydra.nixos.org/build/345442165
>
> any ideas why?

That is really weird indeed.
zitadel itself is not in the diff, but it depends on its zitadel-console build, which pulls in protoc-gen-js.

I did some quick testing on Darwin. Locally, the build succeeds because Nix relies on the FOD hash and pulls the result from the binary cache, bypassing the need to build the dependencies. However, if I remove the hash from zitadel console.nix to force a rebuild, zitadel fails due to protoc-gen-js.

So I assume that's why zitadel shows up as removed. But I'm not sure why `zitadel` is not failing on Hydra...
https://hydra.nixos.org/build/345442165#tabs-build-deps

Edit: Looks like both protoc-gen-js and zitadel packages are severely outdated... https://repology.org/project/zitadel/versions (including a screenshot due to repology domain issues)
https://github.com/user-attachments/assets/75a4c660-944c-4a18-a682-05e9976e48c0
