From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Tue, 07 Oct 2025 20:39:03 +0000
Message-ID: <432957.rc2411853643@nixpkgs.nixlore.dev>
In-Reply-To: <432957.rc2410547640@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.rc2410547640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2411853643
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/special/buildenv.section.md b/doc/build-helpers/special/buildenv.section.md
> @@ -0,0 +1,65 @@
> [...]
> +
> +Unlike [`symlinkJoin`](#trivial-builder-symlinkJoin),
> +`buildEnv` takes special care of the outputs to link
> +and checks for content collisions across the paths by default.
> +Such functionalities make `buildEnv` suitable to construct environment wrappers such as an interpreter with modules or a program with extensions.
> +For example, [`python.withPackage`](#attributes-on-interpreters-packages) is based on `buildEnv`.
> +
> +The constructed package's layout is considered an implementation detail of `buildEnv`,

That one is added by myself without prior consensus or evidence.

I didn't change the layout in this PR or PR #434815. Still, the current implementation heavily prefers directory symlinks and is very hard to edit imperatively. (Even more so than `symlinkJoin`, which uses directories and symlink-to-files.) I guess it would/could be changed one day to add some mutation capacity.

Maybe I should remove the statement from this PR.
